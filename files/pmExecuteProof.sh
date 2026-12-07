#!/bin/bash

## $1 is home folder
## $2 is target folder
## $3 is the proofMode
##      0: perform all new
##      1: perform only those not finished
## $4 is the proofMode2
##      0: perform all
##      1: stop when found
##      >2: stop when found or after x minutes
## $5 is the amout of parallelization
##      0: none
##      1: on?
## $6 is the documentation mode
##      2: on   

executeSubProof(){
    wait -n; ($1/files/pmExecuteSubProof.sh $1 $2 $3 $4); echo "done with $2"
}

cd $2

if [ -f "proofs/checks.log" ]; then

    if  [ "$5" = "0" ]; then
        cat proofs/checks.log | while read LINE
        do
            $1/files/pmExecuteSubProof.sh $1 proofs/$LINE $3 $6
            
            if [ "$4" = "1" ] && grep -q "DONE (FAIL*" proofs/$LINE/log.log; then
                if  [ "$6" != "0" ]; then
                    echo "PM:           Subproof failed, proof stopped"
                    echo "-----------------------------------------------"
                fi
                break
            fi
        done
    else
        echo "#!/bin/bash" | tee $PWD/pmExecuteAllSubproofs.sh &> /dev/null
        cat proofs/checks.log | while read LINE
        do  
            echo 'if [ $(jobs -r | wc -l) -ge'" $5 ]; then" | tee -a $PWD/pmExecuteAllSubproofs.sh &> /dev/null
            echo '    wait $(jobs -r -p | head -1)' | tee -a $PWD/pmExecuteAllSubproofs.sh &> /dev/null
            echo 'fi' | tee -a $PWD/pmExecuteAllSubproofs.sh &> /dev/null
            echo "($1/files/pmExecuteSubProof.sh $1 proofs/$LINE $3 $6) &" | tee -a $PWD/pmExecuteAllSubproofs.sh &> /dev/null
        done
        echo "wait" | tee -a $PWD/pmExecuteAllSubproofs.sh &> /dev/null
        chmod +x pmExecuteAllSubproofs.sh

        set -m
        $PWD/pmExecuteAllSubproofs.sh &
        some_pid=$!

        trap "kill -- -${some_pid}" INT

        if ! [ "$4" = "0" ]; then
            typeset -i num=0
            typeset -i maxTime=$(($4*6))

            sleep 1
            while [ $(jobs -r | wc -l) -gt 0 ]
            do  
                num=$num+1
                cat proofs/checks.log | while read LINE
                do  
                    if [ -f "proofs/$LINE/finished" ] && grep -q "fail" proofs/$LINE/finished; then
                        kill -- -${some_pid}
                        if  [ "$6" != "0" ]; then
                            echo "PM:           Subproof failed, proof stopped"
                            echo "-----------------------------------------------"
                        fi
                        break 2
                    fi
                done

                sleep 10
                if [ $4 -gt 1 ] && [ "$num" = "$maxTime" ]; then
                    kill -- -${some_pid}
                    if  [ "$6" != "0" ]; then
                        echo "PM:           $4 minutes passed, proof stopped"
                        echo "-----------------------------------------------"
                    fi
                    break 2
                fi
            done
        fi
        
        wait &> /dev/null

        rm -f $PWD/pmExecuteAllSubproofs.sh
    fi
fi

if  [ "$6" != "0" ]; then
    echo "PM:       All subproofs done"
    echo "-----------------------------------------------"
fi

cd $1