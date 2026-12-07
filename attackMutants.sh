#!/bin/bash

## $1 is the task:
##      0: all
##      1: prepare mutations
##      2: check all mutations

## $2 is the documentation mode
##      0: none
##      1: basic
##      2: detailed


### needed by pmCheckDepth.sh:
## $3 is the design folder
## $4 is the max depth

### needed by preparation:
## $5 is Mode (BMC or INDUCT)
## $6 is the proof group
##      0: all
##      1: basic
##      2: liveness
##      3: regfile
##      4: all but regfileExtended
##      5: regfileExtended

### needed by execution:
## $7 is the proofMode
##      0: perform all new
##      1: perform only those not finished
## $8 is the proofMode2
##      0: perform all
##      1: stop when found
## $9 is the amout of parallelization
##      0: none
##      *: number of parallel threads

date | tee $3/time.log

rm -f $3/results.log
rm -f $3/unkilled.log

## Copying all files ferom reference to all mutations
if  [ "$1" = "0" ] || [ "$1" = "1" ]; then
    echo "--------------------------------------------------------"
    echo "MUT:   Preparing Mutations for $3"

    chmod +x pm.sh
    ./pm.sh 2 $2 $3/reference $4 $5
    for md in $3/*; do
        if ! [ "$md" = "$3/reference" ]; then
            rm -f $md/Check.sby
            cp -n -a $3/reference/. $md &> /dev/null
        fi
    done
fi

## Executing all mutations
if  [ "$1" = "0" ] || [ "$1" = "2" ]; then
    echo "--------------------------------------------------------"
    echo "MUT:   Trying to kill Mutations for $3"

    chmod +x pm.sh
    echo "MUT:       Executing $3/reference"
    
    ./pm.sh 3 $2 $3/reference $4 $5 $6 $7 $8 $9
    ./pm.sh 4 $2 $3/reference $4 $5 $6 $7 $8 $9
    ./pm.sh 5 $2 $3/reference $4 $5 $6 $7 $8 $9
    ./pm.sh 6 $2 $3/reference $4 $5 $6 $7 $8 $9

    if [ -f "$3/reference/failed_results.log" ] && FAILED=$(wc -l < $3/reference/failed_results.log) && [ $FAILED -gt 0 ]; then 
        echo "--------------------------------------------------------"
        echo "MUT:       Reference failed, stopping proof"
    else
        typeset -i num=0
        typeset -i current=0
        typeset -i killed=0
        
        for md in $3/*; do
            if ! [ "$md" = "$3/reference" ] && ! [ "$md" = "$3/time.log" ]; then
                num=$num+1
            fi
        done

        for md in $3/*; do
            if ! [ "$md" = "$3/reference" ] && ! [ "$md" = "$3/time.log" ]; then
                current=$current+1

                echo "MUT:       Executing $md               $current/$num"

                ./pm.sh 3 $2 $md $4 $5 $6 $7 $8 $9
                ./pm.sh 4 $2 $md $4 $5 $6 $7 $8 $9
                ./pm.sh 5 $2 $md $4 $5 $6 $7 $8 $9
                ./pm.sh 6 $2 $md $4 $5 $6 $7 $8 $9
            fi
        done

        echo "--------------------------------------------------------"
        echo "MUT:   Collecting mutation results for $3"
        chmod +x checkMutationResults.sh
        ./checkMutationResults.sh $3
    fi
fi

date | tee -a $3/time.log
echo "--------------------------------------------------------"