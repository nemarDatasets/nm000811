VERDICT: FIX

# QA review: osf_d5yrf (NERD, Neuroimaging EEG and fNIRS Dataset) (lane 7, rv_03, 2026-11-05)

## Summary
28 csv recordings (fnirs1..28; fnirs29/30 excluded) converted by the table reader with the new time_format option
(converter 9572e5c44c; GeneratedBy and code/summary.json agree). Gates: validator 0 errors, round trip 28/28 exact,
privacy 0, MNE 28/28, 0 events. The data path looks right (raw 760/850 columns, clock time -> seconds, no clock values
written). Main problem: the stimulus logs use the same wall clock and date as the fNIRS files and fall inside the
recordings, so events can be aligned. README says they cannot be ("wall-clock times only"), and they are left out.
The logs also give each participant's sex.

## Findings

### P1-1 Events are derivable but not converted, and the README implies they cannot be
- Evidence: fNIRS_stimuli_TXT/stimuli_fnirs<k>.txt (82 lines each, k=1..30) have rows '<date>, <hh:mm:ss.ffffff>\t<text>'
  (Start time, Resting state crosshair beginning/end, questionnaire answers, fixation cross / black screen, OASIS image file
  shown). For k=1..28 the log date equals the date of the fNIRS csv time column; the first log row is 2-22 s after the first
  fNIRS sample for 24/28 (k=4: 91 s after; k=8, 18, 19 start 9-40 s before), and the logs end inside or shortly after the recording
  (e.g. k=1: rows from +4 s to +988 s of a 992 s recording). Known gaps says "carry wall-clock times only; not mapped",
  and the Events section says the release has no event markers.
- Fix: (needs code) a stim-log reader: onset = log clock - first fNIRS clock sample (same date), trial_type = text with the
  per-image file path reduced to category/image name, keep rows outside [0, end] out and count them. Until then (config),
  correct the README text (PROPOSED_CONFIG known_gaps/events_note): logs share the fNIRS clock and can be aligned; not yet converted.
  Caveat to state: the logs and the fNIRS file are assumed to use the same computer clock (not stated in the release); for
  several participants the log runs past the end of the fNIRS file (k=3, 12, 13, 15, 23: 60-150 s), so check the alignment
  on a few resting-state blocks before releasing events.

### P1-2 Participant sex in the release, but participants.tsv says no demographics found
- Evidence: line 2 of every stimuli log is "Gender: m|f" (k=1..30; 4 f / 24 m among k=1..28). README Participants:
  "No per-subject demographic table was found in the release". The statement is false as written.
- Fix: (needs code: participants from log line) add `sex` to participants.tsv from the log; or (config, now) a participants_note
  saying sex is recorded in fNIRS_stimuli_TXT/stimuli_fnirs<k>.txt ("Gender:" line) and not yet carried over.

### P2-1 README "Signal type (census): Hb concentration" contradicts the converted signal
- Evidence: README Contents; channels are NIRSCWAMPLITUDE (raw 760/850); HbO/HbR/HbT columns are explicitly not converted.
- Fix: print the census value only next to what was converted ("census: Hb concentration (the files also hold raw 760/850 intensities,
  which are what this copy converts)") or drop it.

### P2-2 10-5 channel pair names are only in README text
- Evidence: channels.tsv names S1_D1..S12_D12; table_note lists F4-FFC4h ... P3-CPP3h. Fix: (needs code) carry the source label
  per channel into channels.tsv (e.g. a `source_label` column, or name "F4-FFC4h 760").

### P2-3 Device-derived HbO/HbR/HbT not converted, EEG_CSV not converted
- Documented in Known gaps; fine. Consider a processed derivative later.

### P3-1 Name keeps the literal quotes: "\"NERD\" = \"Neuroimaging EEG and fNIRS Dataset\"". Fix: name below.
### P3-2 Authors: one entry "Jaroslaw Zygarlicki" is given-family order, the rest family, given (as in the OSF metadata). Optional normalisation.
### P3-3 Sampling irregular (fs 10.5-12.5 Hz per file from median interval); documented in SamplingFrequencyNote. Fine.

## Checks performed
- Packet, gate_report, conversion_report, config, README, dataset_description, l7/tables/osf_d5yrf.md.
- Source (read-only): fNIRS_CSV header column order; first/last time per file vs stimuli logs (dates and clock offsets, no values copied);
  log row kinds and counts; Gender lines.
- Privacy: SNIRF/sidecars carry no clock times (per note and gate); file names with date-times not reused (subject = fnirs<k>).
  The stimuli logs include questionnaire answers and timestamps: when events are added, write relative onsets only, never the clock.
- Licence CC-BY-4.0 from OSF metadata; consistent.

## Not covered
- Visual check of alignment (e.g. haemodynamic response to resting/blocks); EEG files; the two excluded files; OASIS image
  categories file (OASIS.csv) for trial_type mapping.

## NEEDS_CODE
- stim log reader (clock-aligned onsets from fNIRS_stimuli_TXT/stimuli_fnirs<k>.txt, relative seconds only) -> events.tsv.
- participants column from a per-subject text line (log line "Gender: m|f" -> sex).
- channel source labels into channels.tsv.

## PROPOSED_CONFIG
```json
{
 "reader": "table",
 "include_regex": "(^|/)fNIRS_CSV/fnirs\\d+_[0-9-]+\\.csv$",
 "exclude_regex": "fNIRS_CSV/fnirs(29|30)_",
 "subject_regex": "fnirs(\\d+)_[0-9-]+\\.csv$",
 "task": "oasisimages",
 "name": "NERD: Neuroimaging EEG and fNIRS Dataset (fNIRS part)",
 "table": {
  "kind": "csv",
  "sep": ",",
  "header": true,
  "time_col": "time",
  "time_format": "%Y-%m-%d %H:%M:%S.%f",
  "columns": "-(760|850)$",
  "kind_map": {
   "raw:760": "-760$",
   "raw:850": "-850$"
  },
  "kind_source": "header of every fNIRS_CSV/fnirs<k>_*.csv: 'time', 12 x '<a>-<b>-760', 12 x '<a>-<b>-850', then '<a>-<b>-HbO|HbR|HbT' for the same 12 channels (61 columns; local head read, lane 7 tables osf_d5yrf.md); the 760/850 columns are the raw light intensity per wavelength"
 },
 "table_note": "csv per participant (fNIRS_CSV/fnirs<k>_<date-time>.csv): wall-clock time column (date + clock with ms, ~0.093 s steps; parsed to seconds from the first sample, clock values not written), raw intensity at 760 and 850 nm for 12 channels named by 10-5 optode pairs in column order F4-FFC4h, FC4-FFC4h, C4-FCC4h, CP4-CCP4h, P4-CPP4h, FCz-Cz, CPz-Pz, F3-FFC3h, FC3-FFC3h, C3-FCC3h, CP3-CCP3h, P3-CPP3h (channel k = S<k>_D<k>), plus device-derived HbO/HbR/HbT columns.",
 "events_note": "No events.tsv yet. The release's stimulus logs (fNIRS_stimuli_TXT/stimuli_fnirs<k>.txt: start, resting-state crosshair begin/end, questionnaire answers, fixation cross, black screen, OASIS image shown) carry date + clock time on the same date as the fNIRS file's own clock column and fall within the recordings, so they can be aligned by clock difference (assuming one computer clock, not stated in the release); they are not converted in this version.",
 "participants_note": [
  "Participant sex is recorded in the release (line 'Gender: m|f' of fNIRS_stimuli_TXT/stimuli_fnirs<k>.txt) and is not yet carried into participants.tsv."
 ],
 "known_gaps": [
  "fnirs29 and fnirs30 are not converted: their time column has whole-second resolution ('dd-Mon-yyyy hh:mm:ss', 10-12 rows per second share one value), so no time vector, and the rate is not stated anywhere in the release",
  "device and sampling rate not stated in the release (no README or linked paper); the time vector is the file's own clock-time column",
  "which label of each pair is the source and which the detector is not stated: source/detector indices are channel numbers 1-12 in header order (see table_note)",
  "the device-derived HbO/HbR/HbT columns are not converted (raw 760/850 intensities only); signal unit not stated -> n/a",
  "events: the stimulus logs fNIRS_stimuli_TXT/stimuli_fnirs<k>.txt share the fNIRS clock (same date, rows inside the recording) and could be aligned; not converted yet. For some participants the log continues 60-150 s past the end of the fNIRS file",
  "participant sex is in the stimulus logs ('Gender:' line), not yet in participants.tsv",
  "file names carry recording date-times; they are never copied (subject label = the fnirs<k> number); EEG_CSV not converted",
  "task label 'oasisimages' from the release folder Images_OASI (OASIS picture set) and the stimuli logs; no task description in the release"
 ]
}
```
