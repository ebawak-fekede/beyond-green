// Command runs evaluates frozen suites in disposable exports of a Git revision.
// Run from this repository inside nix develop:
//
//	go run ./subjects/intervals/experiments/examples-vs-properties/runs \
//	  -revision cf1a2ed -out subjects/intervals/experiments/examples-vs-properties/runs/round-01
//
// Only the supplied mutation's unique text replacement is applied to each
// export. The caller's working files are never modified. Each suite runs with
// Go's test cache disabled. A test-level failure is a detection; build failures
// and other package-level failures are invalid evaluations, not detections.
package main

import (
	"bytes"
	"context"
	"encoding/json"
	"flag"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
	"time"
)

const experiment = "subjects/intervals/experiments/examples-vs-properties"
const subject = "subjects/intervals/intervals.go"

type mutation struct {
	ID          string `json:"id"`
	Description string `json:"description"`
	Before      string `json:"before"`
	After       string `json:"after"`
}

type result struct {
	Variant string `json:"variant"`
	Suite   string `json:"suite"`
	Outcome string `json:"outcome"`
	Elapsed string `json:"elapsed"`
	Log     string `json:"log"`
}

type report struct {
	Revision  string     `json:"revision"`
	GoVersion string     `json:"go_version"`
	Platform  string     `json:"platform"`
	Started   string     `json:"started_utc"`
	Mutations []mutation `json:"mutations"`
	Results   []result   `json:"results"`
}

func command(dir, name string, args ...string) ([]byte, error) {
	ctx, cancel := context.WithTimeout(context.Background(), 2*time.Minute)
	defer cancel()
	cmd := exec.CommandContext(ctx, name, args...)
	cmd.Dir = dir
	return cmd.CombinedOutput()
}

func must(err error) {
	if err != nil {
		panic(err)
	}
}

func main() {
	revision := flag.String("revision", "", "required frozen suite revision")
	out := flag.String("out", "", "required new directory for evidence; never overwritten")
	flag.Parse()
	if *revision == "" || *out == "" {
		flag.Usage()
		os.Exit(2)
	}
	rootBytes, err := command("", "git", "rev-parse", "--show-toplevel")
	must(err)
	root := strings.TrimSpace(string(rootBytes))
	outDir, err := filepath.Abs(*out)
	must(err)
	// A new directory prevents accidentally replacing evidence from an earlier run.
	must(os.Mkdir(outDir, 0o755))
	rev, err := command(root, "git", "rev-parse", *revision+"^{commit}")
	must(err)
	goVersion, err := command(root, "go", "version")
	must(err)
	platform, err := command(root, "go", "env", "GOOS", "GOARCH")
	must(err)
	data, err := os.ReadFile(filepath.Join(root, experiment, "faults/mutations.json"))
	must(err)
	var mutations []mutation
	must(json.Unmarshal(data, &mutations))
	r := report{
		Revision: strings.TrimSpace(string(rev)), GoVersion: strings.TrimSpace(string(goVersion)),
		Platform: strings.TrimSpace(string(platform)), Started: time.Now().UTC().Format(time.RFC3339),
		Mutations: mutations,
	}
	archive, err := command(root, "git", "archive", r.Revision)
	must(err)
	variants := append([]mutation{{ID: "baseline"}}, mutations...)
	for _, variant := range variants {
		results := evaluate(outDir, archive, variant)
		r.Results = append(r.Results, results...)
		for _, entry := range results {
			fmt.Printf("%s\t%s\t%s\n", entry.Variant, entry.Suite, entry.Outcome)
			if variant.ID == "baseline" && entry.Outcome != "pass" {
				panic("baseline must pass; see " + entry.Log)
			}
		}
	}
	encoded, err := json.MarshalIndent(r, "", "  ")
	must(err)
	must(os.WriteFile(filepath.Join(outDir, "results.json"), append(encoded, '\n'), 0o644))
}

func evaluate(outDir string, archive []byte, variant mutation) []result {
	dir, err := os.MkdirTemp("", "beyond-green-intervals-")
	must(err)
	defer os.RemoveAll(dir) // Only the disposable directory created above.
	unpack := exec.Command("tar", "-x", "-C", dir)
	unpack.Stdin = bytes.NewReader(archive)
	unpackOutput, err := unpack.CombinedOutput()
	if err != nil {
		panic(fmt.Sprintf("unpack: %v: %s", err, unpackOutput))
	}
	if variant.ID != "baseline" {
		file := filepath.Join(dir, subject)
		original, err := os.ReadFile(file)
		must(err)
		if strings.Count(string(original), variant.Before) != 1 {
			panic("mutation must match exactly once: " + variant.ID)
		}
		mutated := strings.Replace(string(original), variant.Before, variant.After, 1)
		must(os.WriteFile(file, []byte(mutated), 0o644))
	}
	var results []result
	for _, suite := range []string{"examples", "properties"} {
		start := time.Now()
		log, runErr := command(dir, "go", "test", "-count=1", "-json", "./"+experiment+"/suites/"+suite)
		elapsed := time.Since(start)
		logName := variant.ID + "-" + suite + ".jsonl"
		must(os.WriteFile(filepath.Join(outDir, logName), log, 0o644))
		outcome := "pass"
		if runErr != nil {
			outcome = "invalid"
			// Require an actual failing test event, not just nonzero exit status.
			for _, line := range bytes.Split(log, []byte("\n")) {
				var event struct{ Action, Test string }
				if json.Unmarshal(line, &event) == nil && event.Action == "fail" && event.Test != "" {
					outcome = "detected"
				}
			}
		} else if variant.ID != "baseline" {
			outcome = "survived"
		}
		results = append(results, result{
			Variant: variant.ID, Suite: suite, Outcome: outcome,
			Elapsed: elapsed.String(), Log: logName,
		})
	}
	return results
}
