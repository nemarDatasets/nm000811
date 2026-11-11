# fnirs-montage derivative of nm000811 (tier T7p: placements stated in the dataset's own text)

The recordings of this dataset carry no optode positions. This derivative (geomd0_v24, base commit `8969fd8474707fe996265919b2a58b0b37bda905`, refs/remotes/origin/main of the paper-lane clone) records the placements the dataset's own paper text, README, dataset_description.json and sourcedata documentation state, with the quoted line, file and line number as evidence. Raw files are not modified.

## Tier T7p (heuristic)

- Every row of `paper_placements.tsv` is quoted from a text file of this dataset (`file`, `line`, `quote`). Nothing is inferred from figures or from other datasets.
- `kind` = label: a standard 10-05 position named in a placement statement, placed at its standard_1005 template position (MNE `standard_1005` = colin27_1005, fsaverage MRI mm). These are the probe's stated anchor or coverage positions, not a measured position of each optode.
- `kind` = coordinate: a row of a coordinate table in the stated space (MNI used as fsaverage MRI mm, Talairach as reported); `assigned_to` gives the channel number the table states, which is the paper's numbering and is not mapped to the SNIRF measurement list here.
- `assigned_to` S<n>/D<n> only when the text ties the position to that optode number on the same line; those optodes are listed in `paper_optodes.tsv` (when present). Optode numbering in the paper may differ from the SNIRF numbering: check before use.
- No `*_space-fsaverage_optodes.tsv` is written for T7p, because the text does not give a position for every optode of the recordings.

## Space

fsaverage MRI (FreeSurfer surface RAS) coordinates in millimetres. fsaverage's talairach.xfm is the identity, so these are also MNI305 coordinates; MNI152 coordinates reported by a source were used as reported (MNI152 and MNI305 differ by a few millimetres).

## This dataset

- Text files read: 6 (sourcedata/paper/10.17605_osf.io_d5yrf.txt, sourcedata/paper/LICENSE.txt, README, dataset_description.json, sourcedata/README, sourcedata/osf_d5yrf/Images_OASI/Images_important_info.rtf); unread: 0.
- Evidence rows: 24 ({'label:channel': 24}); distinct 10-05 names: C3, C4, CCP3h, CCP4h, CP3, CP4, CPP3h, CPP4h, CPz, Cz, F3, F4, FC3, FC4, FCC3h, FCC4h, FCz, FFC3h, FFC4h, P3, P4, Pz.
- Explicitly numbered optodes: 0 sources, 0 detectors.
