# Review packet: osf_d5yrf

- cid: osf:d5yrf | family: table | census format: generic:csv | device: unknown | licence: CC-BY-4.0 | census hours unknown | census participants unknown
- BIDS tree: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/work/osf_d5yrf/bids
- converter snapshot: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/7c18783a3b/scripts/fnirs_bids (commit 7c18783a3b)
- dataset config: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/7c18783a3b/scripts/fnirs_bids/configs/osf_d5yrf.json

## Gate report
```json
{
 "id": "osf_d5yrf",
 "validator": {
  "rc": 0,
  "errors": 0,
  "warnings": 841,
  "codes": {
   "warning:SIDECAR_KEY_RECOMMENDED": 560,
   "warning:JSON_KEY_RECOMMENDED": 253,
   "warning:EVENTS_TSV_MISSING": 28
  },
  "schema": "1.2.7",
  "validator": null
 },
 "roundtrip": {
  "n": 28,
  "ok": 28,
  "data_exact": 28,
  "n_times_ok": 28,
  "time_equal": 28,
  "mne_ok": 28
 },
 "events": {
  "expected": 0,
  "tsv": 0,
  "src_stim_rows": 0,
  "duplicate_rows": 0,
  "placeholder_rows": 0,
  "from_source_events_tsv": 0
 },
 "warnings": [],
 "privacy": {
  "n_files": 145,
  "findings": 0,
  "kinds": {},
  "tokens_checked": 0
 },
 "files": 145,
 "bytes": 69262297,
 "subjects": 28,
 "hours": 8.157,
 "verdict": "GATE_OK",
 "reasons": []
}
```
## Conversion report summary
- selected format table; formats seen {'table': 28, 'duplicates_by_fingerprint': 0}; selected 28; ok 28; fail 0; subjects 28 (census measured unknown); hours 8.157; subject rules {'regex': 28}
- errors: 0
- first and last recordings (of 28):
  - {"bids": "sub-10/nirs/sub-10_task-oasisimages_nirs.snirf", "n_times_src": 11129, "n_times_out": 11129, "n_ch_src": 24, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 10.7527, "duration_s": 1035.0, "pos_dim": 0, "mne_ok": true, "notes": ["signal table without a probe layout: source/detector indices are the table channel numbers", "time from the clock-time column 'time' relative to the first sample (clock values not written)"], "types": {"NIRSCWAMPLITUDE": 24}}
  - {"bids": "sub-11/nirs/sub-11_task-oasisimages_nirs.snirf", "n_times_src": 11677, "n_times_out": 11677, "n_ch_src": 24, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 10.7527, "duration_s": 1085.96, "pos_dim": 0, "mne_ok": true, "notes": ["signal table without a probe layout: source/detector indices are the table channel numbers", "time from the clock-time column 'time' relative to the first sample (clock values not written)"], "types": {"NIRSCWAMPLITUDE": 24}}
  - {"bids": "sub-12/nirs/sub-12_task-oasisimages_nirs.snirf", "n_times_src": 10924, "n_times_out": 10924, "n_ch_src": 24, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 12.5, "duration_s": 873.92, "pos_dim": 0, "mne_ok": true, "notes": ["signal table without a probe layout: source/detector indices are the table channel numbers", "time from the clock-time column 'time' relative to the first sample (clock values not written)"], "types": {"NIRSCWAMPLITUDE": 24}}
  - {"bids": "sub-08/nirs/sub-08_task-oasisimages_nirs.snirf", "n_times_src": 11384, "n_times_out": 11384, "n_ch_src": 24, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 11.236, "duration_s": 1013.18, "pos_dim": 0, "mne_ok": true, "notes": ["signal table without a probe layout: source/detector indices are the table channel numbers", "time from the clock-time column 'time' relative to the first sample (clock values not written)"], "types": {"NIRSCWAMPLITUDE": 24}}
  - {"bids": "sub-09/nirs/sub-09_task-oasisimages_nirs.snirf", "n_times_src": 10976, "n_times_out": 10976, "n_ch_src": 24, "data_exact": true, "time_equal": true, "events_src": 0, "events_tsv": 0, "events_from": "reader_stim", "fs": 10.5263, "duration_s": 1042.72, "pos_dim": 0, "mne_ok": true, "notes": ["signal table without a probe layout: source/detector indices are the table channel numbers", "time from the clock-time column 'time' relative to the first sample (clock values not written)"], "types": {"NIRSCWAMPLITUDE": 24}}
- aggregates over recordings: {'data_exact': 28, 'time_equal': 28, 'mne_ok': 28, 'optodes_differ_from_first_run': 0, 'pos_dim_0': 28, 'events_from_reader_stim': 28}

## Tree (top level + first subject; tree total 145 files)
- .bidsignore
- .git
- .gitignore
- .nemar
- README
- code
- dataset_description.json
- participants.json
- participants.tsv
- sub-01
- sub-02
- sub-03
- sub-04
- sub-05
- sub-06
- sub-07
- sub-08
- sub-09
- sub-10
- sub-11
- sub-12
- sub-13
- sub-14
- sub-15
- sub-16

## dataset_description.json
```
{
  "Name": "NERD: Neuroimaging EEG and fNIRS Dataset (fNIRS part)",
  "BIDSVersion": "1.10.0",
  "DatasetType": "raw",
  "License": "CC-BY-4.0",
  "Authors": [
    "Luckiewicz, Adrian",
    "Lysiak, Adam",
    "Ruszczak, Bogdan",
    "Pelc, Mariusz",
    "Jaroslaw Zygarlicki",
    "Kawala-Sterniuk, Aleksandra",
    "Gorzelanczyk, Edward J."
  ],
  "ReferencesAndLinks": [
    "https://doi.org/10.17605/osf.io/d5yrf",
    "https://osf.io/d5yrf"
  ],
  "GeneratedBy": [
    {
      "Name": "fnirs_bids converter (ieeg-discovery-agent, scripts/fnirs_bids)",
      "Version": "7c18783a3b",
      "CodeURL": "https://github.com/bruAristimunha/ieeg-discovery-agent/tree/fnirs-bids/scripts/fnirs_bids",
      "Description": "Conversion of the public release to BIDS-NIRS for a private NEMAR copy"
    }
  ],
  "SourceDatasets": [
    {
      "DOI": "doi:10.17605/osf.io/d5yrf",
      "URL": "https://osf.io/d5yrf"
    }
  ],
  "HowToAcknowledge": "Please cite the original data release (see SourceDatasets)."
}

```
## participants.tsv
```
participant_id
sub-01
sub-02
sub-03
sub-04
sub-05
sub-06
sub-07
sub-08
sub-09
sub-10
sub-11
sub-12
sub-13
sub-14
sub-15
sub-16
sub-17
sub-18
sub-19
sub-20
sub-21
sub-22
sub-23
sub-24
sub-25
sub-26
sub-27
sub-28

```
## participants.json
```
{
  "participant_id": {
    "Description": "BIDS subject label (source code kept when it is a plain code; otherwise replaced by p### to avoid identifying names)"
  }
}

```
## README
```
# NERD: Neuroimaging EEG and fNIRS Dataset (fNIRS part)

Private NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). It is not for publication by this deposit; please obtain and cite the original release.

## Original description (repository metadata, shortened)

Neuroimaging EEG and fNIRS

## Source

- Repository: osf (osf:d5yrf)
- Dataset DOI: https://doi.org/10.17605/osf.io/d5yrf
- URL: https://osf.io/d5yrf
- Creators (repository metadata): Luckiewicz, Adrian; Lysiak, Adam; Ruszczak, Bogdan; Pelc, Mariusz; Jaroslaw Zygarlicki; Kawala-Sterniuk, Aleksandra; Gorzelanczyk, Edward J.
- Publication year: 2024
- Licence stated by the source: CC-BY-4.0 (https://creativecommons.org/licenses/by/4.0/legalcode)

## Contents of this copy

- Recordings converted: 28 of 28 selected (table files in the release); subjects: 28; total duration: 8.157 h.
- fNIRS recording files found by the census, by format: {'table': 28}. Only the table files were converted.
- Other files in the release, not converted (file type: count, from the census inventory): {'jpg': 1166, 'csv': 63, 'pdf': 2, 'rtf': 1}. They stay available from the source repository.
- Tasks (BIDS task labels): oasisimages.
- Signal type (census): Hb concentration (table names/headers).
- BIDS channel types in the converted files (channel count over all runs): {'NIRSCWAMPLITUDE': 672}. channels.tsv units are n/a unless the SNIRF file states a dataUnit.

## Participants

- participants.tsv lists the 28 converted subjects. Only participant_id is given as a column; see the notes below for what the release states about the participants.
- Participant sex is recorded in the release (line 'Gender: m|f' of fNIRS_stimuli_TXT/stimuli_fnirs<k>.txt) and is not yet carried into participants.tsv.

## Conversion

- signal tables were written to SNIRF 1.1. Raw light-intensity columns became CW amplitude channels (SNIRF dataType 1, one channel per source-detector pair and wavelength); values are unchanged. The tables carry no probe pair list, so source/detector indices are the channel numbers of the export (S<k>_D<k>), not optode identities; no positions are stored (optodes n/a).
- csv per participant (fNIRS_CSV/fnirs<k>_<date-time>.csv): wall-clock time column (date + clock with ms, ~0.093 s steps; parsed to seconds from the first sample, clock values not written), raw intensity at 760 and 850 nm for 12 channels named by 10-5 optode pairs in column order F4-FFC4h, FC4-FFC4h, C4-FCC4h, CP4-CCP4h, P4-CPP4h, FCz-Cz, CPz-Pz, F3-FFC3h, FC3-FFC3h, C3-FCC3h, CP3-CCP3h, P3-CPP3h (channel k = S<k>_D<k>), plus device-derived HbO/HbR/HbT columns.
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 28 of 28 converted files open with mne.io.read_raw_snirf (MNE-Python).
- Original files are not included under sourcedata/ in this copy (they keep acquisition dates and source folder names that this copy removes); they remain available from the source repository.
- Notes from the readers: signal table without a probe layout: source/detector indices are the table channel numbers; time from the clock-time column 'time' relative to the first sample (clock values not written).

## Optode positions

- The converted recording files carry no optode positions. Probe layouts or positions kept in other files of the release (for example probeInfo.mat or layout files) are not converted; optodes.tsv lists the optodes with n/a coordinates.
- Census position class: (e) none.

## Events

- 0 events over all runs.
- The converted files carry no events. No events.tsv yet. The release's stimulus logs (fNIRS_stimuli_TXT/stimuli_fnirs<k>.txt: start, resting-state crosshair begin/end, questionnaire answers, fixation cross, black screen, OASIS image shown) carry date + clock time on the same date as the fNIRS file's own clock column and fall within the recordings, so they can be aligned by clock difference (assuming one computer clock, not stated in the release); they are not converted in this version.

## Known gaps

- no associated paper identified.
- fnirs29 and fnirs30 are not converted: their time column has whole-second resolution ('dd-Mon-yyyy hh:mm:ss', 10-12 rows per second share one value), so no time vector, and the rate is not stated anywhere in the release.
- device and sampling rate not stated in the release (no README or linked paper); the time vector is the file's own clock-time column.
- which label of each pair is the source and which the detector is not stated: source/detector indices are channel numbers 1-12 in header order (see table_note).
- the device-derived HbO/HbR/HbT columns are not converted (raw 760/850 intensities only); signal unit not stated -> n/a.
- events: the stimulus logs fNIRS_stimuli_TXT/stimuli_fnirs<k>.txt share the fNIRS clock (same date, rows inside the recording) and could be aligned; not converted yet. For some participants the log continues 60-150 s past the end of the fNIRS file.
- participant sex is in the stimulus logs ('Gender:' line), not yet in participants.tsv.
- file names carry recording date-times; they are never copied (subject label = the fnirs<k> number); EEG_CSV not converted.
- task label 'oasisimages' from the release folder Images_OASI (OASIS picture set) and the stimuli logs; no task description in the release.


```
## sample sub-01/nirs/sub-01_task-oasisimages_nirs.json
```
{
  "TaskName": "oasisimages",
  "SamplingFrequency": 11.7647,
  "NIRSChannelCount": 24,
  "NIRSSourceOptodeCount": 12,
  "NIRSDetectorOptodeCount": 12,
  "RecordingDuration": 992.885,
  "RecordingType": "continuous",
  "SamplingFrequencyNote": "SamplingFrequency is 1 / median sample interval: the time vector is not exactly regular; the exact sample times are in the SNIRF time array"
}

```
## sample sub-01/nirs/sub-01_task-oasisimages_channels.tsv
```
name	type	source	detector	wavelength_nominal	units	status
S1_D1 760	NIRSCWAMPLITUDE	S1	D1	760.0	n/a	good
S2_D2 760	NIRSCWAMPLITUDE	S2	D2	760.0	n/a	good
S3_D3 760	NIRSCWAMPLITUDE	S3	D3	760.0	n/a	good
S4_D4 760	NIRSCWAMPLITUDE	S4	D4	760.0	n/a	good
S5_D5 760	NIRSCWAMPLITUDE	S5	D5	760.0	n/a	good
S6_D6 760	NIRSCWAMPLITUDE	S6	D6	760.0	n/a	good
S7_D7 760	NIRSCWAMPLITUDE	S7	D7	760.0	n/a	good
S8_D8 760	NIRSCWAMPLITUDE	S8	D8	760.0	n/a	good
S9_D9 760	NIRSCWAMPLITUDE	S9	D9	760.0	n/a	good
S10_D10 760	NIRSCWAMPLITUDE	S10	D10	760.0	n/a	good
S11_D11 760	NIRSCWAMPLITUDE	S11	D11	760.0	n/a	good
S12_D12 760	NIRSCWAMPLITUDE	S12	D12	760.0	n/a	good
S1_D1 850	NIRSCWAMPLITUDE	S1	D1	850.0	n/a	good
S2_D2 850	NIRSCWAMPLITUDE	S2	D2	850.0	n/a	good
S3_D3 850	NIRSCWAMPLITUDE	S3	D3	850.0	n/a	good
S4_D4 850	NIRSCWAMPLITUDE	S4	D4	850.0	n/a	good
S5_D5 850	NIRSCWAMPLITUDE	S5	D5	850.0	n/a	good
S6_D6 850	NIRSCWAMPLITUDE	S6	D6	850.0	n/a	good
S7_D7 850	NIRSCWAMPLITUDE	S7	D7	850.0	n/a	good
S8_D8 850	NIRSCWAMPLITUDE	S8	D8	850.0	n/a	good
S9_D9 850	NIRSCWAMPLITUDE	S9	D9	850.0	n/a	good
S10_D10 850	NIRSCWAMPLITUDE	S10	D10	850.0	n/a	good
S11_D11 850	NIRSCWAMPLITUDE	S11	D11	850.0	n/a	good
S12_D12 850	NIRSCWAMPLITUDE	S12	D12	850.0	n/a	good

```
## sample sub-01/nirs/sub-01_task-oasisimages_events.tsv
```

```
## sample sub-01/nirs/sub-01_optodes.tsv
```
name	type	x	y	z	template_x	template_y	template_z
S1	source	n/a	n/a	n/a	n/a	n/a	n/a
S2	source	n/a	n/a	n/a	n/a	n/a	n/a
S3	source	n/a	n/a	n/a	n/a	n/a	n/a
S4	source	n/a	n/a	n/a	n/a	n/a	n/a
S5	source	n/a	n/a	n/a	n/a	n/a	n/a
S6	source	n/a	n/a	n/a	n/a	n/a	n/a
S7	source	n/a	n/a	n/a	n/a	n/a	n/a
S8	source	n/a	n/a	n/a	n/a	n/a	n/a
S9	source	n/a	n/a	n/a	n/a	n/a	n/a
S10	source	n/a	n/a	n/a	n/a	n/a	n/a
S11	source	n/a	n/a	n/a	n/a	n/a	n/a
S12	source	n/a	n/a	n/a	n/a	n/a	n/a
D1	detector	n/a	n/a	n/a	n/a	n/a	n/a
D2	detector	n/a	n/a	n/a	n/a	n/a	n/a
D3	detector	n/a	n/a	n/a	n/a	n/a	n/a
D4	detector	n/a	n/a	n/a	n/a	n/a	n/a
D5	detector	n/a	n/a	n/a	n/a	n/a	n/a
D6	detector	n/a	n/a	n/a	n/a	n/a	n/a
D7	detector	n/a	n/a	n/a	n/a	n/a	n/a
D8	detector	n/a	n/a	n/a	n/a	n/a	n/a
D9	detector	n/a	n/a	n/a	n/a	n/a	n/a
D10	detector	n/a	n/a	n/a	n/a	n/a	n/a
D11	detector	n/a	n/a	n/a	n/a	n/a	n/a
D12	detector	n/a	n/a	n/a	n/a	n/a	n/a

```
## sample sub-01/nirs/sub-01_coordsystem.json
```
{
  "NIRSCoordinateSystem": "Other",
  "NIRSCoordinateUnits": "n/a",
  "NIRSCoordinateSystemDescription": "The source file stores no optode positions; optodes.tsv coordinates are n/a."
}

```
