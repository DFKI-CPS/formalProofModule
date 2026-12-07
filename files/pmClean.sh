#!/bin/bash

## $1 is target folder

echo "cleaning $1/proofs/"

for md in $1/proofs/*; do
    cat $1/includes | while read LINE
    do  
        if [ "$md" = "$1/proofs/RegFile_4" ]
        then
            for mdr in $1/proofs/RegFile_4/*; do
                if [ "$LINE" != "includes" ] && [ "$LINE" != "proofs" ]; then
                    #echo "removing $mdr/$LINE"
                    rm -f $mdr/$LINE
                fi
                rm -f $mdr/Formal_Proof_ModuleV2.sv
            done
        elif [ "$md" = "$1/proofs/RegFile_5" ]
        then
            for mdr in $1/proofs/RegFile_5/*; do
                if [ "$LINE" != "includes" ] && [ "$LINE" != "proofs" ]; then
                    #echo "removing $mdr/$LINE"
                    rm -f $mdr/$LINE
                fi
                rm -f $mdr/Formal_Proof_ModuleV2.sv
            done
        elif [ "$md" = "$1/proofs/RegFile_6" ]
        then
            for mdr in $1/proofs/RegFile_6/*; do
                if [ "$LINE" != "includes" ] && [ "$LINE" != "proofs" ]; then
                    #echo "removing $mdr/$LINE"
                    rm -f $mdr/$LINE
                fi
                rm -f $mdr/Formal_Proof_ModuleV2.sv
            done
        elif [ "$md" = "$1/proofs/RegFile_7" ]
        then
            for mdr in $1/proofs/RegFile_7/*; do
                if [ "$LINE" != "includes" ] && [ "$LINE" != "proofs" ]; then
                    #echo "removing $mdr/$LINE"
                    rm -f $mdr/$LINE
                fi
                rm -f $mdr/Formal_Proof_ModuleV2.sv
            done
        else
            if [ "$LINE" != "includes" ] && [ "$LINE" != "proofs" ]; then
                #echo "removing $md/$LINE"
                rm -f $md/$LINE
            fi

            rm -f $md/Formal_Proof_ModuleV2.sv
        fi
    done
done