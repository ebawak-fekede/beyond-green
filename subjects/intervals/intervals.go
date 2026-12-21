// Package intervals merges closed intervals on an ordered number line.
package intervals

import (
	"slices"
	"sort"
)

// Interval includes both endpoints. Valid intervals satisfy Start <= End.
// Integer endpoints describe continuous intervals: [0, 0] and [1, 1]
// are disjoint, since the points between 0 and 1 are not covered.
type Interval struct {
	Start int
	End   int
}

// Merge returns the canonical union of ranges, sorted by Start.
// Overlapping intervals and intervals sharing an endpoint are merged.
// Disjoint intervals remain separate, even when their integer endpoints differ
// by one. Empty input produces nil. The input is never modified or aliased by
// a nonempty result. Reversed intervals panic; there is no partial result.
//
// After sorting a copy, only the last accumulated interval can overlap the next.
// Extending that interval preserves the union; appending starts a new component.
// Comparisons, rather than endpoint subtraction/addition, avoid integer overflow.
func Merge(ranges []Interval) []Interval {
	for _, r := range ranges {
		if r.Start > r.End {
			panic("intervals: reversed endpoints")
		}
	}
	if len(ranges) == 0 {
		return nil
	}
	ordered := slices.Clone(ranges)
	sort.Slice(ordered, func(i, j int) bool {
		if ordered[i].Start == ordered[j].Start {
			return ordered[i].End < ordered[j].End
		}
		return ordered[i].Start < ordered[j].Start
	})

	result := []Interval{ordered[0]}
	for _, next := range ordered[1:] {
		last := &result[len(result)-1]
		if next.Start <= last.End {
			if next.End > last.End {
				last.End = next.End
			}
		} else {
			result = append(result, next)
		}
	}
	return result
}
