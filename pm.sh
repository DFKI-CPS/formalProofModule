#!/bin/bash

## $1 is the task:
##      0: all
##      1: build ProofModule
##      2: check Depth and build sby file
##      3: prepare subproofs
##      4: execute subproofs
##      5: collect results subproofs
##      6: cleanup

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
##      3: regfile 1 - 3
##      4: all but regfileExtended
##      5: regfile4
##      6: regfile5
##      7: regfile6
##      8: regfile7

### needed by execution:
## $7 is the proofMode
##      0: perform all new
##      1: perform only those not finished
## $8 is the proofMode2
##      0: perform all
##      1: stop when found
##      >2: stop when found or after x minutes
## $9 is the amout of parallelization
##      0: none
##      *: number of parallel threads


## building verilog files from the spinal-code
if  [ "$1" = "0" ] || [ "$1" = "1" ]; then
    if  [ "$2" = "1" ] || [ "$2" = "2" ]; then
        echo "-----------------------------------------------"
        echo "PM:   Building verilog instances"
        echo "-----------------------------------------------"

    fi
    cd  files
    sbt "runMain Formal_Proof_Module_allSubProofs" #?> /dev/null
    {
        echo "verilogDone"
    } > $5/verilogDone
    cd ..
fi

## checking depth for liveness/proof condition and building Check.sby script
if  [ "$1" = "0" ] || [ "$1" = "2" ]; then
    if [ -f "files/$5/verilogDone" ] && [ -f "$3/Formal_Proof_Module_Wrapper.sv" ]; then
        if  [ "$2" = "1" ] || [ "$2" = "2" ]; then
            echo "-----------------------------------------------"
            echo "PM:   Checking Depth (max $4) and building Check.sby file for $3"
            echo "-----------------------------------------------"
        fi
        chmod +x files/pmCheckDepth.sh
        files/pmCheckDepth.sh $PWD $3 $4 $2
    else
        echo "PM:   Cannot check Depth for $3, because verilog files or verilog wrapper are missing"
        echo "-----------------------------------------------"
    fi  
fi

## prepare subproofs
if  [ "$1" = "0" ] || [ "$1" = "3" ]; then
    if [ -f "$3/Check.sby" ]; then
        if  [ "$2" = "1" ] || [ "$2" = "2" ]; then
            echo "-----------------------------------------------"
            echo "PM:   Preparing $5 subproofs for group $6 for $3"
            echo "-----------------------------------------------"
        fi
        chmod +x files/pmPrepareProof.sh
        files/pmPrepareProof.sh $PWD $3 BMC $6
    else
        echo "PM:   Cannot prepare subproofs for $3, because Check.sby file is missing"
        echo "-----------------------------------------------"
    fi
fi

## executing subproofs
if  [ "$1" = "0" ] || [ "$1" = "4" ]; then
    if [ -f "$3/proofs/checks.log" ]; then
        if  [ "$2" = "1" ] || [ "$2" = "2" ]; then
            echo "-----------------------------------------------"
            echo "PM:   Executing prepared subproofs for $3"
            if  [ "$7" == "0" ]; then
                echo "      - all new"
            fi
            if  [ "$8" == "1" ]; then
                echo "      - stopping when found"
            fi
            if  [ $8 -gt 1 ]; then
                echo "      - stopping when found or after $8 minutes"
            fi
            if  [ "$9" != "0" ]; then
                echo "      - parallelization activated: $9 parallel threads"
            fi
            echo "-----------------------------------------------"
        fi
        chmod +x files/pmExecuteProof.sh
        chmod +x files/pmExecuteSubProof.sh
        files/pmExecuteProof.sh $PWD $3 $7 $8 $9 $2
    else
        echo "PM:   Cannot execute subproofs for $3, because checks.log file is missing"
        echo "-----------------------------------------------"
    fi
fi

## collecting results
if  [ "$1" = "0" ] || [ "$1" = "5" ]; then
    if  [ "$2" = "1" ] || [ "$2" = "2" ]; then
        echo "-----------------------------------------------"
        echo "PM:   Collecting results for $3"
        echo "-----------------------------------------------"
    fi
    if [ -d "$PWD/$3/proofs" ]; then
        chmod +x files/pmResults.sh
        files/pmResults.sh $3/proofs $2
    else
        echo "PM:   Cannot collect results for $3, no proof folder"
        echo "-----------------------------------------------"
    fi
fi

## cleaning
if  [ "$1" = "0" ] || [ "$1" = "6" ]; then
    if  [ "$2" = "1" ] || [ "$2" = "2" ]; then
        echo "-----------------------------------------------"
        echo "PM:   Clean folders"
        echo "-----------------------------------------------"
    fi
    chmod +x files/pmClean.sh
    files/pmClean.sh $3
fi