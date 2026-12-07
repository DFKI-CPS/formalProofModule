#!/bin/bash

## $1 is home folder
## $2 is target folder
## $3 is Mode (BMC or INDUCT?)
## $4 0: all, 1: basic checks, 2: Liveness checks, 3: RegFile checks 1, 4: All but Regfile check 2, 5: RegFile_4 checks, 6: RegFile_5 checks, 7: RegFile_6 checks, 8: RegFile_7 checks

cd $2

mkdir -p proofs

{
    ls
} > includes

case $4 in
    "0")
        #echo "ProofModule:  performing full $1 proof on $3/$4 using $2.sby"
        {   
            # Basic
            echo "Reg"
            echo "Pc"
            echo "Mem"
            echo "Exception"
            echo "Fetch"

            # Liveness
            echo "Live1"
            echo "Live2"
            echo "Live3"

            ## Regfile
            echo "RegFile_1"
            echo "RegFile_2"
            echo "RegFile_3"
            typeset -i i=1
            while  (( $i <= 32 ))
            do
                echo "RegFile_4/$i"
                echo "RegFile_5/$i"
                echo "RegFile_6/$i"
                echo "RegFile_7/$i"
                i=$i+1
            done
        } > proofs/checks.log
        ;;

    "1")
        #echo "ProofModule:  performing basic $1 proof on $3/$4 using $2.sby"
        {   
            # Basic
            echo "Reg"
            echo "Pc"
            echo "Mem"
            echo "Exception"
            echo "Fetch"
        } > proofs/checks.log
        ;;

    "2")
        #echo "ProofModule:  performing liveness $1 proof on $3/$4 using $2.sby"
        {   
            # Liveness
            echo "Live1"
            echo "Live2"
            echo "Live3"
        } > proofs/checks.log
        ;;

    "3")
        #echo "ProofModule:  performing first regfile $1 proof on $3/$4 using $2.sby"
        {   
            ## Regfile 1-3
            echo "RegFile_1"
            echo "RegFile_2"
            echo "RegFile_3"
        } > proofs/checks.log
        ;;

    "4")
        #echo "ProofModule:  performing first regfile $1 proof on $3/$4 using $2.sby"
        {   
            # Basic
            echo "Reg"
            echo "Pc"
            echo "Mem"
            echo "Exception"
            echo "Fetch"

            # Liveness
            echo "Live1"
            echo "Live2"
            echo "Live3"

            ## Regfile
            echo "RegFile_1"
            echo "RegFile_2"
            echo "RegFile_3"
        } > proofs/checks.log
        ;;

    "5")
        #echo "ProofModule:  performing second regfile $1 proof on $3/$4 using $2.sby"
        {   
            ## Regfile 4
            typeset -i i=1
            while  (( $i <= 32 ))
            do
                echo "RegFile_4/$i"
                i=$i+1
            done
        } > proofs/checks.log
        ;;
        
    "6")
        #echo "ProofModule:  performing second regfile $1 proof on $3/$4 using $2.sby"
        {   
            ## Regfile 5
            typeset -i i=1
            while  (( $i <= 32 ))
            do
                echo "RegFile_5/$i"
                i=$i+1
            done
        } > proofs/checks.log
        ;;
        
    "7")
        #echo "ProofModule:  performing second regfile $1 proof on $3/$4 using $2.sby"
        {   
            ## Regfile 6
            typeset -i i=1
            while  (( $i <= 32 ))
            do
                echo "RegFile_6/$i"
                i=$i+1
            done
        } > proofs/checks.log
        ;;
        
    "8")
        #echo "ProofModule:  performing second regfile $1 proof on $3/$4 using $2.sby"
        {   
            ## Regfile 7
            typeset -i i=1
            while  (( $i <= 32 ))
            do
                echo "RegFile_7/$i"
                i=$i+1
            done
        } > proofs/checks.log
        ;;
    *)
        echo "PM:           Unknown operator nr.4 -> can only be 0, 1, 2, 3 or 4"
        ;;
esac

if [ -f "proofs/checks.log" ]; then
    cat proofs/checks.log | while read LINE
    do
        mkdir -p proofs/$LINE
        cp $1/files/$3/$LINE/Formal_Proof_ModuleV2.sv proofs/$LINE

        cat includes | while read LINE2
        do
            if [ "$LINE2" != "includes" ] && [ "$LINE2" != "proofs" ]; then
                cp $LINE2 proofs/$LINE
            fi
        done
    done
fi

cd $1