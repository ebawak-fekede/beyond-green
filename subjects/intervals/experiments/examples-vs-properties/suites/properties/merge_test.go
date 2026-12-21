package properties

import (
	"math/rand"
	"slices"
	"testing"

	"example.com/beyond-green/subjects/intervals"
)

const (
	seed  = 20261221
	cases = 2000
	bound = 8
)

// The generator is deliberately bounded. This suite makes no claim to sample
// the full int range, and uses no shrinking framework: failures retain seed,
// case index, and input for replay.
func TestGeneratedProperties(t *testing.T) {
	rng := rand.New(rand.NewSource(seed))
	for n := 0; n < cases; n++ {
		input := make([]intervals.Interval, rng.Intn(9))
		for i := range input {
			a := rng.Intn(2*bound+1) - bound
			b := rng.Intn(2*bound+1) - bound
			input[i] = intervals.Interval{Start: min(a, b), End: max(a, b)}
		}
		before := slices.Clone(input)
		got := intervals.Merge(input)
		fail := func(format string, args ...any) {
			t.Helper()
			t.Logf("seed=%d case=%d input=%v output=%v", seed, n, before, got)
			t.Fatalf(format, args...)
		}
		if !slices.Equal(input, before) {
			fail("input was modified")
		}
		if len(input) == 0 && got != nil {
			fail("empty input must return nil")
		}
		for i, r := range got {
			if r.Start > r.End || r.Start < -bound || r.End > bound {
				fail("invalid or out-of-domain output interval %v", r)
			}
			if i > 0 && got[i-1].End >= r.Start {
				fail("output is not sorted into separate components")
			}
		}

		// Independent union oracle: scan membership, without sorting or merging.
		// Half-integer probes matter: [0,0] U [1,1] does not contain 0.5.
		// For integer endpoints in this bounded domain, endpoint and midpoint
		// probes distinguish all coverage cells. This does not enumerate inputs.
		for point := -2*bound - 1; point <= 2*bound+1; point++ {
			if covers(before, point) != covers(got, point) {
				fail("union differs at doubled coordinate %d", point)
			}
		}
		if again := intervals.Merge(got); !slices.Equal(got, again) {
			fail("merging is not idempotent: second output=%v", again)
		}
		reversed := slices.Clone(before)
		slices.Reverse(reversed)
		if reordered := intervals.Merge(reversed); !slices.Equal(got, reordered) {
			fail("reversing input order changed the result: %v", reordered)
		}
		if len(got) > 0 {
			got[0].Start = -99
			if !slices.Equal(input, before) {
				fail("output aliases input")
			}
		}
	}
}

// doubledPoint represents a point in units of one half. The test's small domain
// makes this arithmetic safe; it is not an oracle for arbitrary int endpoints.
func covers(ranges []intervals.Interval, doubledPoint int) bool {
	for _, r := range ranges {
		if 2*r.Start <= doubledPoint && doubledPoint <= 2*r.End {
			return true
		}
	}
	return false
}

func TestGeneratedReversedEndpointsPanic(t *testing.T) {
	for end := -bound; end < bound; end++ {
		func() {
			defer func() {
				if recover() == nil {
					t.Errorf("expected panic for [%d,%d]", end+1, end)
				}
			}()
			intervals.Merge([]intervals.Interval{{Start: end + 1, End: end}})
		}()
	}
}
