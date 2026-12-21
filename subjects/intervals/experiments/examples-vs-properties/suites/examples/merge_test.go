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
		{"single", []intervals.Interval{{2, 4}}, []intervals.Interval{{2, 4}}},
		{"unsorted overlap", []intervals.Interval{{5, 8}, {1, 6}}, []intervals.Interval{{1, 8}}},
		{"nested", []intervals.Interval{{1, 9}, {2, 3}}, []intervals.Interval{{1, 9}}},
		{"touching", []intervals.Interval{{0, 2}, {2, 5}}, []intervals.Interval{{0, 5}}},
		{"integer adjacency is not overlap", []intervals.Interval{{0, 0}, {1, 1}}, []intervals.Interval{{0, 0}, {1, 1}}},
		{"duplicates", []intervals.Interval{{-2, 3}, {-2, 3}}, []intervals.Interval{{-2, 3}}},
		{"chain", []intervals.Interval{{4, 6}, {0, 2}, {2, 4}}, []intervals.Interval{{0, 6}}},
		{"separate components", []intervals.Interval{{8, 9}, {-3, -1}, {0, 4}, {1, 2}}, []intervals.Interval{{-3, -1}, {0, 4}, {8, 9}}},
		{"extreme endpoints", []intervals.Interval{{maxInt, maxInt}, {minInt, minInt}}, []intervals.Interval{{minInt, minInt}, {maxInt, maxInt}}},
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
	intervals.Merge([]intervals.Interval{{0, 3}, {5, 2}})
}
