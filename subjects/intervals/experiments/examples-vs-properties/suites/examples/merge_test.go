package examples

import (
	"slices"
	"testing"

	"example.com/beyond-green/subjects/intervals"
)

// These answers are worked out from the closed-interval contract, not by
// recording Merge's output. They document particular decisions visibly.
func TestExamples(t *testing.T) {
	maxInt := int(^uint(0) >> 1)
	minInt := -maxInt - 1
	tests := []struct {
		name string
		in   []intervals.Interval
		want []intervals.Interval
	}{
		{"empty", nil, nil},
		{"single", []intervals.Interval{{Start: 2, End: 4}}, []intervals.Interval{{Start: 2, End: 4}}},
		{"unsorted overlap", []intervals.Interval{{Start: 5, End: 8}, {Start: 1, End: 6}}, []intervals.Interval{{Start: 1, End: 8}}},
		{"nested", []intervals.Interval{{Start: 1, End: 9}, {Start: 2, End: 3}}, []intervals.Interval{{Start: 1, End: 9}}},
		{"touching", []intervals.Interval{{Start: 0, End: 2}, {Start: 2, End: 5}}, []intervals.Interval{{Start: 0, End: 5}}},
		{"integer adjacency is not overlap", []intervals.Interval{{Start: 0, End: 0}, {Start: 1, End: 1}}, []intervals.Interval{{Start: 0, End: 0}, {Start: 1, End: 1}}},
		{"duplicates", []intervals.Interval{{Start: -2, End: 3}, {Start: -2, End: 3}}, []intervals.Interval{{Start: -2, End: 3}}},
		{"chain", []intervals.Interval{{Start: 4, End: 6}, {Start: 0, End: 2}, {Start: 2, End: 4}}, []intervals.Interval{{Start: 0, End: 6}}},
		{"separate components", []intervals.Interval{{Start: 8, End: 9}, {Start: -3, End: -1}, {Start: 0, End: 4}, {Start: 1, End: 2}}, []intervals.Interval{{Start: -3, End: -1}, {Start: 0, End: 4}, {Start: 8, End: 9}}},
		{"extreme endpoints", []intervals.Interval{{Start: maxInt, End: maxInt}, {Start: minInt, End: minInt}}, []intervals.Interval{{Start: minInt, End: minInt}, {Start: maxInt, End: maxInt}}},
	}
	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			before := slices.Clone(tt.in)
			got := intervals.Merge(tt.in)
			if !slices.Equal(got, tt.want) || (got == nil) != (tt.want == nil) {
				t.Fatalf("Merge(%v) = %v; want %v (nil=%v)", before, got, tt.want, tt.want == nil)
			}
			if !slices.Equal(tt.in, before) {
				t.Fatalf("input changed: before=%v after=%v", before, tt.in)
			}
			if len(got) > 0 {
				got[0].Start = 42
				if !slices.Equal(tt.in, before) {
					t.Fatalf("output aliases input: before=%v after=%v", before, tt.in)
				}
			}
		})
	}
}

func TestReversedEndpointsPanic(t *testing.T) {
	defer func() {
		if recover() == nil {
			t.Fatal("expected a panic for reversed endpoints")
		}
	}()
	intervals.Merge([]intervals.Interval{{Start: 0, End: 3}, {Start: 5, End: 2}})
}
