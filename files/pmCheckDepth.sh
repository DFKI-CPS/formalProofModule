#!/bin/bash

buildSBY(){
    {
        echo "[tasks]"
        echo "cover"
        echo "bmc"
        echo ""
        echo "[options]"
        echo "cover: mode cover"
        echo "cover: depth $1"
        echo "bmc: mode bmc"
        echo "bmc: depth $1"
        echo ""
        echo "[engines]"
        echo "smtbmc yices"
        echo ""
        echo "[script]"
        echo "read_verilog -formal Formal_Proof_Module_Wrapper.sv"
        echo "prep -top Formal_Proof_Module_Wrapper"
        echo ""
        echo "[files]"
        cat includes | while read LINE
        do
            if [ "$LINE" != "includes" ] && [ "$LINE" != "proofs" ] && [ "$LINE" != "log.log" ]; then
                echo $LINE
            fi
        done
    } > Check.sby
}

## $1 is the home folder
## $2 the design folder
## $3 is the max depth
## $4 is the documentation mode

cd $2

rm -f includes
rm -f log.log
rm -f -r Check_cover
rm -f Formal_Proof_ModuleV2.sv

cp $1/files/BMC/Coverage/Formal_Proof_ModuleV2.sv* .

{
    ls
} > includes

typeset -i depth=14    # Test?

buildSBY $depth

sby -f Check.sby cover &> log.log

while  grep -l "DONE (FAIL*" log.log  > /dev/null;
do  
    if  [ "$4" == "2" ]; then
        echo "PM:           depth $depth did not work"
    fi

    if [[ $depth == $3 ]]
    then
        echo "PM:       could not find coverage for the maximum depth of $3"
        echo "-----------------------------------------------"
        rm Check.sby
        break
    fi

    depth=$depth+1
    
    buildSBY $depth
    
    sby -f Check.sby cover &> log.log
done 

if grep -l "DONE (PASS*" log.log  > /dev/null;
then      
    echo "PM:       Success, Check.sby configured for $depth cycles"
    echo "-----------------------------------------------"
fi

rm includes
rm log.log
rm -r Check_cover
rm Formal_Proof_ModuleV2.sv
cd $1