#!/bin/bash
# Rewrites the functional-image paths in a PLS session file so they point at each
# subject's FEAT example_func image. Paths below are from the original workstation;
# edit start_file / old_path for your machine.
# Usage: ./fix_feat_paths.sh <session_file>

start_file="\/path\/to\/Narratives-SFA\/FEAT\/Bronx-with-covariate\/"
end_file="_task-bronx_bold_Bronx.feat\/example_func.nii.gz"

sub=`grep -oE 'sub-[0-9]{3}' $1`

old_path="\/path\/to\/Narratives-SFA\/Freesurfer\/bronx-func\/${sub}\/rest\/001\/fmcpr.up.sm5.mni305.2mm.nii.gz"

new_path=$start_file$sub$end_file

sed -ir "s/${old_path}/${new_path}/g" $1

#adding back the sub-XXX that I mistakenly erased from the file...
#cat sub.names | while read line || [[ -n $line ]]; do sed -ri "s/(\/path\/to\/Narratives-SFA\/Freesurfer\/bronx-func\/)(\/rest\/001\/fmcpr.up.sm5.mni305.2mm.nii.gz)/\1$line\2/g" "bronx${sess}_fmri_data.txt"; sess=$((sess++)); done
