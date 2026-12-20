# Localising Meaning: semantic frame analysis of the Narratives fMRI dataset

Repository: https://github.com/davidjlemay/Narrative-Semantic-Frame-Analysis

Code, event files and summary results for the paper

> Lemay, D. J. *Localising Meaning: Mapping Neuro-Semantic Function Through Semantic Frame Analysis.* arXiv preprint, [ARXIV ID – to be added].

The study labels each transcript segment of four Narratives stories (Running from the Bronx, It's Not the Fall, Tunnel, I am Pieman) as **locative** or **performative** using FrameNet frames parsed with open-SESAME, then models the BOLD response to the two frame types with FSL FEAT and a group mean-centred PLS (Pieman + Bronx).

## Repository layout

```
notebooks/
  01_parse_frames_open-sesame.ipynb        sentence-split transcripts, run open-SESAME (target, frame, argument id)
  02_frame_counts.ipynb                    frame counts per story (writes data/frame_counts/Frame-Counts.csv)
  03_align_frames_to_transcript_times.ipynb  match parsed frames to timed transcript segments
  archive/                                 earlier version of notebook 03
  exploratory/                             functional connectivity sketch (not reported in the paper)
data/
  events/          onset/duration files per story used to build the FEAT explanatory variables
                   (transcript text removed; see "Data" below)
  frame_counts/    FrameNet frame counts for all Narratives stories
analysis/pls/      PLS batch files (session template, group analysis settings, ROI coordinates)
results/
  tables/          FEAT cluster tables and cortical structure labels behind Tables 1–6
  figures/pls/     network-level summaries of the four PLS latent variables
  maps/            group bootstrap-ratio map for PLS latent variable 1
scripts/
  fix_feat_paths.sh  points PLS session files at each subject's FEAT output
```

## Data

The fMRI data are the public Narratives dataset on OpenNeuro (ds002345; Nastase et al., 2019, https://doi.org/10.18112/openneuro.ds002345.v1.0.1). Nothing here is participant-level imaging data. Download the dataset from OpenNeuro and point `SFA_DATA_ROOT` at your working folder.

The event files keep onsets, durations and frame labels only. The transcript text was removed because the stories belong to their original producers; the timed transcripts can be regenerated from the Narratives stimuli.

## Pipeline

1. **Transcripts.** Audio was transcribed and segmented (segments under 20 s) with Trint; word onsets for the speech covariate came from Google Cloud Speech-to-Text.
2. **Frame parsing.** `notebooks/01` runs open-SESAME (Swayamdipta et al., 2017) with its FrameNet 1.7 pretrained models.
3. **Frame timing.** `notebooks/03` attaches frames to timed segments; each segment is assigned to the locative or performative category by majority, ties excluded.
4. **GLM.** FSL FEAT 6.00, two-level analysis, cluster threshold Z > 2.3, corrected p = .05, word-onset covariate.
5. **PLS.** McIntosh lab PLS toolbox (MATLAB), mean-centred task PLS, 500 bootstraps, 100 permutations, temporal window 8 TRs. Settings are in `analysis/pls/`.

## Environment

```
conda env create -f environment.yml
conda activate localising-meaning
export SFA_DATA_ROOT=/path/to/your/working/folder
```

FSL 6.0, MATLAB with the PLS toolbox, and open-SESAME are installed separately.

## Known issues

- `notebooks/01`, second cell: the `print(...)` call has a syntax error left from the original draft.
- `notebooks/02` uses `papertype=` in `plt.savefig`, which newer Matplotlib versions no longer accept.
- The notebooks were written against a local folder layout; paths now go through `DATA_ROOT` but folder names inside it are unchanged.

## Citation

See `CITATION.cff`. Please also cite the Narratives dataset.

## License

- **Code** (`notebooks/`, `scripts/`, `analysis/`): MIT, see `LICENSE`.
- **Derived data, tables and figures** (`data/`, `results/`): CC BY-NC 4.0, see `LICENSE-DATA`.
- `notebooks/exploratory/bronx_functional_connectivity.ipynb` is adapted from a nilearn documentation example (BSD 3-Clause); that notice applies to the adapted portions.
