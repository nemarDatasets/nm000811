[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000811-blue)](https://doi.org/10.82901/nemar.nm000811)

# "NERD" = "Neuroimaging EEG and fNIRS Dataset" (fNIRS subset: affective picture viewing)

This BIDS release contains raw fNIRS light intensities for 28 of the 30 fNIRS participants in NERD. Each participant has one continuous SNIRF recording. The task label `oasisimages` denotes viewing affective pictures from the Open Affective Standardized Image Set (OASIS).

## Source

[OSF project](https://osf.io/d5yrf) · [Dataset DOI](https://doi.org/10.17605/osf.io/d5yrf) · [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)

Luckiewicz, Adrian; Lysiak, Adam; Ruszczak, Bogdan; Pelc, Mariusz; Jaroslaw Zygarlicki; Kawala-Sterniuk, Aleksandra; Gorzelanczyk, Edward J. (2024). Please also cite Kurdi, Lozano and Banaji, *Introducing the Open Affective Standardized Image Set (OASIS)*, Behavior Research Methods 49, 457–470 (2017), as requested by the creators.

The source version in `dataset_description.json` refers to version 1 of the individual fNIRS CSV files in OSF storage. The project DOI covers the collection. The [study paper](https://doi.org/10.24425/bpasts.2024.152605) describes acquisition in section 2.1 and cites this dataset in reference 34.

## File layout

Each `sub-*/nirs/` directory contains one SNIRF recording, its JSON sidecar, channel and optode tables and coordinate metadata. The root participant table lists one label per recording. The `derivatives/` directory holds the montage and NeuralReport summaries.

## Scope and timing

The conversion retained 28 of 30 fNIRS exports. The two omitted exports (fnirs29 and fnirs30) have multiple samples per whole-second timestamp and lack the subsecond timing needed to reconstruct their sample times reliably. The 31 EEG exports, images, questionnaires, stimulus logs, original CSV files and device-derived haemoglobin concentrations are excluded from this tree.

The SNIRF time vectors give seconds since each recording began. The 28 intervals from first to last sample total 8.1565 hours. Including one final sample interval per recording gives about 8.157 hours. Sampling is irregular. Sidecar rates of 10.0 to 12.5 Hz are reciprocals of median sample intervals. The conversion preserved the intensity samples without resampling or filtering.

## Channels and geometry

The Cortivision PHOTON+ recorded 12 measurement pairs at 760 and 850 nm, giving 24 continuous-wave amplitude channels per file. The exports do not specify intensity units. The paper describes 12 light sources and 10 detectors. The conversion uses 12 source and 12 detector indices to represent the pairs in table order because the export does not distinguish source from detector in each pair. These indices cannot establish which detectors were shared. SNIRF positions are NaN. The montage derivative gives template landmarks only.

## Privacy and events

The current tree omits the original stimulus logs, including questionnaire responses and absolute times. The conversion inventory omits dated export filenames. SNIRF measurement date and time fields contain `1985-01-01` / `00:00:00`. The source does not establish a shared clock between logs and recordings, and some logs extend beyond the signal. No event onsets were inferred. For public distribution, the current tree omits original stimulus logs, questionnaire responses, and dated export filenames.

## Ethics

Section 2.1 of the [study paper](https://doi.org/10.24425/bpasts.2024.152605) states

> The research adhered to the principles outlined in the Declaration of Helsinki and obtained approval from the Bioethics Committee of the Nicolaus Copernicus University in Torun—Collegium Medicum in Bydgoszcz, Poland (protocol code no. KB 416/2008, dated September 17, 2008, valid until December 31, 2027).

## Quality checks

NeuralReport loaded all 28 recordings for the quality summary. The light-tier validation in the HTML report uses the first three participants. The earlier channel checks in `code/qc` flagged one recording as an outlier. All 28 recordings remain available for analysis.

## Channel Quality Notes

6 flat, partial-flat, or saturated-ceiling channels were marked `status="bad"` with `status_description` in their respective `*_channels.tsv` tables:
- `sub-01/nirs/sub-01_task-oasisimages_channels.tsv#20(S8_D8 850): partial-flat signal (zero_diff_frac=0.36)`
- `sub-02/nirs/sub-02_task-oasisimages_channels.tsv#13(S1_D1 850): constant/flat signal (val=1)`
- `sub-10/nirs/sub-10_task-oasisimages_channels.tsv#8(S8_D8 760): constant/flat signal (val=1)`
- `sub-10/nirs/sub-10_task-oasisimages_channels.tsv#13(S1_D1 850): constant/flat signal (val=1)`
- `sub-10/nirs/sub-10_task-oasisimages_channels.tsv#20(S8_D8 850): constant/flat signal (val=1)`
- `sub-22/nirs/sub-22_task-oasisimages_channels.tsv#20(S8_D8 850): constant/flat signal (val=1)`

## Procedure Summary

Participants viewed affective pictures from the Open Affective Standardized Image Set (OASIS) while continuous fNIRS light intensities were recorded. Each of the 28 included participants has one continuous SNIRF recording; event onsets are not inferred in this release because source logs do not share a verified clock with the recordings.
