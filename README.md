chmod +x pm.sh
./pm.sh 0 2 reference 20 BMC 4 0 0 16

chmod +x attackMutants.sh
./attackMutants.sh 2 0 yosysMutations1_100 20 BMC 4 1 0 16
./attackMutants.sh 0 0 yosysMutations101_200 20 BMC 4 1 1 16

chmod +x checkMutationResults.sh
./checkMutationResults.sh

## $1 is the task:
## - 0: all
## - 1: build ProofModule
## - 2: check Depth and build sby file
## - 3: prepare subproofs

## $2 is the documentation mode
## - 0: none
## - 1: basic
## - 2: detailed


### needed by pmCheckDepth.sh:
## $3 is the design folder
## $4 is the max depth

### needed by preparation:
## $5 is Mode (BMC or INDUCT)
## $6 is the proof group
## - 0: all
## - 1: basic
## - 2: liveness
## - 3: regfile 1 - 3
## - 4: all but regfileExtended
## - 5: regfile4
## - 6: regfile5
## - 7: regfile6
## - 8: regfile7

### needed by execution:
## $7 is the proofMode
## - 0: perform all new
## - 1: perform only those not finished
## $8 is the proofMode2
## - 0: perform all
## - 1: stop when found
## - >2: stop when found or after x minutes
## $9 is the amout of parallelization
## - 0: none
## - *: number of parallel threads