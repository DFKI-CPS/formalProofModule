#!/bin/bash

echo "start: " | tee timing.log &> /dev/null
date | tee -a timing.log &> /dev/null
./attackMutants.sh 1 2 $1 20 BMC 4 1 1 16
echo "start basic checks: " | tee -a timing.log &> /dev/null
date | tee -a timing.log &> /dev/null
./attackMutants.sh 2 2 $1 20 BMC 4 1 1 16
echo "Finished, start RegFile_4: " | tee -a timing.log &> /dev/null
date | tee -a timing.log &> /dev/null
./attackMutants.sh 2 0 $1 20 BMC 5 1 1 16
echo "Finished, start RegFile_5: " | tee -a timing.log &> /dev/null
date | tee -a timing.log &> /dev/null
./attackMutants.sh 2 0 $1 20 BMC 6 1 1 16
echo "Finished, start RegFile_6: " | tee -a timing.log &> /dev/null
date | tee -a timing.log &> /dev/null
./attackMutants.sh 2 0 $1 20 BMC 7 1 1 16
echo "Finished, start RegFile_7: " | tee -a timing.log &> /dev/null
date | tee -a timing.log &> /dev/null
./attackMutants.sh 2 0 $1 20 BMC 8 1 1 16
echo "Finished: " | tee -a timing.log &> /dev/null
date | tee -a timing.log &> /dev/null