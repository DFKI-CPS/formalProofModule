#!/bin/bash

## $1 is the home folder
## $2 is target folder
## $3 is the proofMode
##      0: perform all new
##      1: perform only those not finished
## $4 is the documentation mode
##      2: on   

cd $2

if [ -f "$PWD/finished" ] && [ "$3" != "0" ]; then #|| [ -f "tagged" ]; then
    if [ "$4" == "2" ]; then
        echo "PM:           $2 already performed"
    fi
else
    if [ "$4" == "2" ]; then
        echo "PM:           Performing $2"
    fi

    {
        echo "tagged"
    } > tagged

    rm -f finished

    ## run Check and log into directory
    sby -f Check.sby bmc &> log.log
    #echo "DONE (FAIL*" &> log.log

    # collect results
    if grep -q "DONE (FAIL*" $PWD/log.log; then
        mkdir -p checkslog
        cp -r Check_bmc/engine_0 checkslog

        {
            echo "fail"
        } > finished
        rm -f tagged

        if [ "$4" == "2" ]; then
            echo "PM:                   -> $2 failed"
        fi
    fi

    if grep -q "DONE (PASS*" $PWD/log.log; then

        {
            echo "pass"
        } > finished
        rm -f tagged

        if [ "$4" == "2" ]; then
            echo "PM:                   -> $2 passed"
        fi
    fi
    rm -f -r Check_bmc
fi

cd $1