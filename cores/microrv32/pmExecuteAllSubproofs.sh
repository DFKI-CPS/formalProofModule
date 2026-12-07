#!/bin/bash
if [ $(jobs -r | wc -l) -ge 16 ]; then
    wait $(jobs -r -p | head -1)
fi
(/root/proofmoduletool/files/pmExecuteSubProof.sh /root/proofmoduletool proofs/Reg 0 2) &
if [ $(jobs -r | wc -l) -ge 16 ]; then
    wait $(jobs -r -p | head -1)
fi
(/root/proofmoduletool/files/pmExecuteSubProof.sh /root/proofmoduletool proofs/Pc 0 2) &
if [ $(jobs -r | wc -l) -ge 16 ]; then
    wait $(jobs -r -p | head -1)
fi
(/root/proofmoduletool/files/pmExecuteSubProof.sh /root/proofmoduletool proofs/Mem 0 2) &
if [ $(jobs -r | wc -l) -ge 16 ]; then
    wait $(jobs -r -p | head -1)
fi
(/root/proofmoduletool/files/pmExecuteSubProof.sh /root/proofmoduletool proofs/Exception 0 2) &
if [ $(jobs -r | wc -l) -ge 16 ]; then
    wait $(jobs -r -p | head -1)
fi
(/root/proofmoduletool/files/pmExecuteSubProof.sh /root/proofmoduletool proofs/Fetch 0 2) &
wait
