#!/bin/bash

## $1 is target folder

#echo "ProofModule:  collecting results for $1"

rm -f $1/results.log
rm -f $1/failed_results.log

typeset -i num=0
typeset -i numDone=0
typeset -i numFail=0

for md in $1/*; do
    if [ "$md" = "$1/RegFile_4" ]
    then
        for mdr in $1/RegFile_4/*; do
            num=$num+1
            if [ -f "$mdr/log.log" ] && [ -f "$mdr/finished" ]; then
                numDone=$numDone+1
                echo "$mdr" | tee -a $1/results.log &> /dev/null
                grep "DONE*" $mdr/log.log | tee -a $1/results.log &> /dev/null
                grep -l "DONE (FAIL*" $mdr/log.log | tee -a $1/failed_results.log &> /dev/null
            fi
        done
    elif [ "$md" = "$1/RegFile_5" ]
    then
        for mdr in $1/RegFile_5/*; do
            num=$num+1
            if [ -f "$mdr/log.log" ] && [ -f "$mdr/finished" ]; then
                numDone=$numDone+1
                echo "$mdr" | tee -a $1/results.log &> /dev/null
                grep "DONE*" $mdr/log.log | tee -a $1/results.log &> /dev/null
                grep -l "DONE (FAIL*" $mdr/log.log | tee -a $1/failed_results.log &> /dev/null
            fi
        done
    elif [ "$md" = "$1/RegFile_6" ]
    then
        for mdr in $1/RegFile_6/*; do
            num=$num+1
            if [ -f "$mdr/log.log" ] && [ -f "$mdr/finished" ]; then
                numDone=$numDone+1
                echo "$mdr" | tee -a $1/results.log &> /dev/null
                grep "DONE*" $mdr/log.log | tee -a $1/results.log &> /dev/null
                grep -l "DONE (FAIL*" $mdr/log.log | tee -a $1/failed_results.log &> /dev/null
            fi
        done
    elif [ "$md" = "$1/RegFile_7" ]
    then
        for mdr in $1/RegFile_7/*; do
            num=$num+1
            if [ -f "$mdr/log.log" ] && [ -f "$mdr/finished" ]; then
                numDone=$numDone+1
                echo "$mdr" | tee -a $1/results.log &> /dev/null
                grep "DONE*" $mdr/log.log | tee -a $1/results.log &> /dev/null
                grep -l "DONE (FAIL*" $mdr/log.log | tee -a $1/failed_results.log &> /dev/null
            fi
        done
    else
        if [ "$md" = "$1/Fetch" ] || [ "$md" = "$1/Reg" ] || [ "$md" = "$1/Exception" ] || [ "$md" = "$1/Mem" ] || [ "$md" = "$1/Pc" ] || [ "$md" = "$1/Live1" ] || [ "$md" = "$1/Live2" ] || [ "$md" = "$1/Live3" ] || [ "$md" = "$1/RegFile_1" ] || [ "$md" = "$1/RegFile_2" ] || [ "$md" = "$1/RegFile_3" ]; then
            num=$num+1
            if [ -f "$md/log.log" ] && [ -f "$md/finished" ]; then
                numDone=$numDone+1
                echo "$md" | tee -a $1/results.log &> /dev/null
                grep "DONE*" $md/log.log | tee -a $1/results.log &> /dev/null
                grep -l "DONE (FAIL*" $md/log.log | tee -a $1/failed_results.log &> /dev/null
            fi
        fi
    fi
done

echo "" | tee -a $1/results.log &> /dev/null
echo "" | tee -a $1/results.log &> /dev/null

if  [ "$2" = "2" ]; then  
    echo "PM:                   -> $numDone/$num finished" | tee -a $1/results.log
fi
if [ -f "$1/failed_results.log" ]; then
    echo "$(wc -l < $1/failed_results.log) failed" | tee -a $1/results.log &> /dev/null
    if  [ "$2" = "2" ]; then  
        echo "PM:                   -> $(wc -l < $1/failed_results.log) failed"
    fi
fi
