# What was left out of the public repository, and why

Source: the "Narratives SFA" Drive folder (originals untouched).

| Item | Size | Why it is out | Suggestion |
|---|---|---|---|
| PiemanBronx_session_files/*_fMRIsessiondata.mat (93 subject files) | ~1.2 GB | Per-subject datamats built from participant scans; too large for git and regenerable from OpenNeuro | Leave out, or deposit on OSF/Zenodo if you want exact reproduction |
| PiemanBronx_session_files/*_fMRIresult.mat | ~35 MB | Large binary PLS results (two are empty files) | OSF/Zenodo with the datamats |
| pieman_bronx_group_bsr_lv1–4_lag0–7 (.img/.hdr) | ~115 MB | Bootstrap-ratio maps for every lag | NeuroVault (made for group maps); LV1 merged map is in results/maps/ |
| sfa_fsl_results.zip | 1.1 GB | All FEAT output folders | NeuroVault for the group z-stat maps; keep the rest private |
| nilearn_cache/ | small | Cache files written by nilearn, not research outputs | Delete |
| PLSlabManual(Feb252010).pdf | 3 MB | Third-party manual, not yours to redistribute | Link to the PLS toolbox site instead |
| LEMAY_cover_letter | — | Personal job application document | Keep private |
| Coherence&Meaning | — | Draft text cut from the manuscript | Keep private (it explains why some references are cited only there) |
| SFA-Neurosemantics docs and appendix | — | Manuscript drafts | The paper goes on arXiv |
| Transcript text inside Stimuli-timepoints.xlsx | — | The stories belong to their producers | Event files keep onsets and labels only |

Duplicates found in Drive (same file twice): bronx_functional_connectivity.ipynb, change_file.sh, and pieman.sessions = pieman_fMRIsessiondata.
