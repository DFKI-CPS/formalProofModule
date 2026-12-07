#!/bin/bash

## $1 is the mutations folder

rm -f $1/unkilled.log
rm -f $1/tagged.log

typeset -i num=0
typeset -i killed=0
typeset -i tagged=0

typeset -i checkedFetch=0
typeset -i checkedException=0
typeset -i checkedMem=0
typeset -i checkedPc=0
typeset -i checkedReg=0

typeset -i checkedLive1=0
typeset -i checkedLive2=0
typeset -i checkedLive3=0

typeset -i checkedRegFile1=0
typeset -i checkedRegFile2=0
typeset -i checkedRegFile3=0

checkedRegFile4=(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)
checkedRegFile5=(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)
checkedRegFile6=(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)
checkedRegFile7=(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)


typeset -i killedFetch=0
typeset -i killedException=0
typeset -i killedMem=0
typeset -i killedPc=0
typeset -i killedReg=0

typeset -i killedLive1=0
typeset -i killedLive2=0
typeset -i killedLive3=0

typeset -i killedRegFile1=0
typeset -i killedRegFile2=0
typeset -i killedRegFile3=0

killedRegFile4=(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)
killedRegFile5=(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)
killedRegFile6=(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)
killedRegFile7=(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)


typeset -i killedFetchAlone=0
typeset -i killedExceptionAlone=0
typeset -i killedMemAlone=0
typeset -i killedPcAlone=0
typeset -i killedRegAlone=0

typeset -i killedLive1Alone=0
typeset -i killedLive2Alone=0
typeset -i killedLive3Alone=0

typeset -i killedRegFile1Alone=0
typeset -i killedRegFile2Alone=0
typeset -i killedRegFile3Alone=0

killedRegFile4_Alone=(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)
killedRegFile5_Alone=(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)
killedRegFile6_Alone=(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)
killedRegFile7_Alone=(0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0)


tag(){
    echo "$1/$2 is tagged" | tee -a tagged.log &> /dev/null
    {
        echo "tagged"
    } > $1/tagged
}


for md in $1/*; do
    if ! [ "$md" = "$1/time.log" ] && ! [ "$md" = "$1/results.log" ] && ! [ "$md" = "$1/unkilled.log" ]; then
        num=$num+1
        # ./pmCollectResults.sh $md
        #if [ -f "$md/tagged" ]; then
        #    rm $md/tagged
        #fi

        if [ -f "$md/proofs/failed_results.log" ] && FAILED=$(wc -l < $md/proofs/failed_results.log) && [ $FAILED -gt 0 ]; then
            killed=$killed+1
        else
            if [ -f "$1/unkilled.log" ]; then
                echo "$md" >> $1/unkilled.log
            else
                echo "$md" > $1/unkilled.log
            fi
            if [ -f "$md/mutation" ]; then
                cat $md/mutation | while read LINE
                do  
                    echo $LINE | tee -a $1/unkilled.log &> /dev/null
                done
            fi
        fi

        if [ -f "$md/proofs/Fetch/log.log" ]; then
            if [ -f "$md/proofs/Fetch/finished" ]; then
                checkedFetch=$checkedFetch+1
            fi
            if grep -q "DONE (FAIL*" $md/proofs/Fetch/log.log; then
                killedFetch=$killedFetch+1
                if [ $FAILED -eq 1 ]; then
                    killedFetchAlone=$killedFetchAlone+1
                fi
            fi
        fi
        #if [ -f "$md/proofs/Fetch/tagged" ]; then
        #    tagged=$tagged+1
        #    tag $md proofs/Fetch
        #fi

        if [ -f "$md/proofs/Exception/log.log" ]; then
            if [ -f "$md/proofs/Exception/finished" ]; then
                checkedException=$checkedException+1
            fi
            if grep -q "DONE (FAIL*" $md/proofs/Exception/log.log; then
                killedException=$killedException+1
                if [ $FAILED -eq 1 ]; then
                    killedExceptionAlone=$killedExceptionAlone+1
                fi
            fi
        fi
        #if [ -f "$md/proofs/Exception/tagged" ]; then
        #    tagged=$tagged+1
        #    tag $md proofs/Exception
        #fi

        if [ -f "$md/proofs/Mem/log.log" ]; then
            if [ -f "$md/proofs/Mem/finished" ]; then
                checkedMem=$checkedMem+1
            fi
            if grep -q "DONE (FAIL*" $md/proofs/Mem/log.log; then
                killedMem=$killedMem+1
                if [ $FAILED -eq 1 ]; then
                    killedMemAlone=$killedMemAlone+1
                fi
            fi
        fi
        #if [ -f "$md/proofs/Mem/tagged" ]; then
        #    tagged=$tagged+1
        #    tag $md proofs/Mem
        #fi

        if [ -f "$md/proofs/Pc/log.log" ]; then
            if [ -f "$md/proofs/Pc/finished" ]; then
                checkedPc=$checkedPc+1
            fi
            if grep -q "DONE (FAIL*" $md/proofs/Pc/log.log; then
                killedPc=$killedPc+1
                if [ $FAILED -eq 1 ]; then
                    killedPcAlone=$killedPcAlone+1
                fi
            fi
        fi
        #if [ -f "$md/proofs/Pc/tagged" ]; then
        #    tagged=$tagged+1
        #    tag $md proofs/Pc
        #fi

        if [ -f "$md/proofs/Reg/log.log" ]; then
            if [ -f "$md/proofs/Reg/finished" ]; then
                checkedReg=$checkedReg+1
            fi
            if grep -q "DONE (FAIL*" $md/proofs/Reg/log.log; then
                killedReg=$killedReg+1
                if [ $FAILED -eq 1 ]; then
                    killedRegAlone=$killedRegAlone+1
                fi
            fi
        fi
        #if [ -f "$md/proofs/Reg/tagged" ]; then
        #    tagged=$tagged+1
        #    tag $md Reg
        #fi

        if [ -f "$md/proofs/Live1/log.log" ]; then
            if [ -f "$md/proofs/Live1/finished" ]; then
                checkedLive1=$checkedLive1+1
            fi
            if grep -q "DONE (FAIL*" $md/proofs/Live1/log.log; then
                killedLive1=$killedLive1+1
                if [ $FAILED -eq 1 ]; then
                    killedLive1Alone=$killedLive1Alone+1
                fi
            fi
        fi
        #if [ -f "$md/proofs/Live1/tagged" ]; then
        #    tagged=$tagged+1
        #    tag $md proofs/Live1
        #fi

        if [ -f "$md/proofs/Live2/log.log" ]; then
            if [ -f "$md/proofs/Live2/finished" ]; then
                checkedLive2=$checkedLive2+1
            fi
            if grep -q "DONE (FAIL*" $md/proofs/Live2/log.log; then
                killedLive2=$killedLive2+1
                if [ $FAILED -eq 1 ]; then
                    killedLive2Alone=$killedLive2Alone+1
                fi
            fi
        fi
        #if [ -f "$md/proofs/Live2/tagged" ]; then
        #    tagged=$tagged+1
        #    tag $md proofs/Live2
        #fi

        if [ -f "$md/proofs/Live3/log.log" ]; then
            if [ -f "$md/proofs/Live3/finished" ]; then
                checkedLive3=$checkedLive3+1
            fi
            if grep -q "DONE (FAIL*" $md/proofs/Live3/log.log; then
                killedLive3=$killedLive3+1
                if [ $FAILED -eq 1 ]; then
                    killedLive3Alone=$killedLive3Alone+1
                fi
            fi
        fi
        #if [ -f "$md/proofs/Live3/tagged" ]; then
        #    tagged=$tagged+1
        #    tag $md proofs/Live3
        #fi

        if [ -f "$md/proofs/RegFile_1/log.log" ]; then
            if [ -f "$md/proofs/RegFile_1/finished" ]; then
                checkedRegFile1=$checkedRegFile1+1
            fi
            if grep -q "DONE (FAIL*" $md/proofs/RegFile_1/log.log; then
                killedRegFile1=$killedRegFile1+1
                if [ $FAILED -eq 1 ]; then
                    killedRegFile1Alone=$killedRegFile1Alone+1
                fi
            fi
        fi
        #if [ -f "$md/proofs/RegFile_1/tagged" ]; then
        #    tagged=$tagged+1
        #    tag $md proofs/RegFile_1
        #fi

        if [ -f "$md/proofs/RegFile_2/log.log" ]; then
            if [ -f "$md/proofs/RegFile_2/finished" ]; then
                checkedRegFile2=$checkedRegFile2+1
            fi
            if grep -q "DONE (FAIL*" $md/proofs/RegFile_2/log.log; then
                killedRegFile2=$killedRegFile2+1
                if [ $FAILED -eq 1 ]; then
                    killedRegFile2Alone=$killedRegFile2Alone+1
                fi
            fi
        fi
        #if [ -f "$md/proofs/RegFile_2/tagged" ]; then
        #    tagged=$tagged+1
        #    tag $md proofs/RegFile_2
        #fi

        if [ -f "$md/proofs/RegFile_3/log.log" ]; then
            if [ -f "$md/proofs/RegFile_3/finished" ]; then
                checkedRegFile3=$checkedRegFile3+1
            fi
            if grep -q "DONE (FAIL*" $md/proofs/RegFile_3/log.log; then
                killedRegFile3=$killedRegFile3+1
                if [ $FAILED -eq 1 ]; then
                    killedRegFile3Alone=$killedRegFile3Alone+1
                fi
            fi
        fi
        
        #if [ -f "$md/proofs/RegFile_3/tagged" ]; then
        #    tagged=$tagged+1
        #    tag $md proofs/RegFile_3
        #fi

        typeset -i i=1
        while  (( $i <= 32 ))
        do
            if [ -f "$md/proofs/RegFile_4/$i/log.log" ]; then
                if [ -f "$md/proofs/RegFile_4/$i/finished" ]; then
                    ((checkedRegFile4[$i-1]+=1))
                fi
                if grep -q "DONE (FAIL*" $md/proofs/RegFile_4/$i/log.log; then
                    ((killedRegFile4[$i-1]+=1))
                    if [ $FAILED -eq 1 ]; then
                        ((killedRegFile4_Alone[$i-1]+=1))
                    fi
                fi
            fi

            if [ -f "$md/proofs/RegFile_5/$i/log.log" ]; then
                if [ -f "$md/proofs/RegFile_5/$i/finished" ]; then
                    ((checkedRegFile5[$i-1]+=1))
                fi
                if grep -q "DONE (FAIL*" $md/proofs/RegFile_5/$i/log.log; then
                    ((killedRegFile5[$i-1]+=1))
                    if [ $FAILED -eq 1 ]; then
                        ((killedRegFile5_Alone[$i-1]+=1))
                    fi
                fi
            fi

            if [ -f "$md/proofs/RegFile_6/$i/log.log" ]; then
                if [ -f "$md/proofs/RegFile_6/$i/finished" ]; then
                    ((checkedRegFile6[$i-1]+=1))
                fi
                if grep -q "DONE (FAIL*" $md/proofs/RegFile_6/$i/log.log; then
                    ((killedRegFile6[$i-1]+=1))
                    if [ $FAILED -eq 1 ]; then
                        ((killedRegFile6_Alone[$i-1]+=1))
                    fi
                fi
            fi

            if [ -f "$md/proofs/RegFile_7/$i/log.log" ]; then
                if [ -f "$md/proofs/RegFile_7/$i/finished" ]; then
                    ((checkedRegFile7[$i-1]+=1))
                fi
                if grep -q "DONE (FAIL*" $md/proofs/RegFile_7/$i/log.log; then
                    ((killedRegFile7[$i-1]+=1))
                    if [ $FAILED -eq 1 ]; then
                        ((killedRegFile7_Alone[$i-1]+=1))
                    fi
                fi
            fi

            i=$i+1
        done
    fi
done
{
    date
    echo ""
    echo "$killed/$num killed"
    echo "Reg:        $killedReg/$checkedReg ($killedRegAlone alone)"
    echo "Pc:         $killedPc/$checkedPc ($killedPcAlone alone)"
    echo "Mem:        $killedMem/$checkedMem ($killedMemAlone alone)"
    echo "Exception:  $killedException/$checkedException ($killedExceptionAlone alone)"
    echo "Fetch:      $killedFetch/$checkedFetch ($killedFetchAlone alone)"
    echo "Live1:       $killedLive1/$checkedLive1 ($killedLive1Alone alone)"
    echo "Live2:       $killedLive2/$checkedLive2 ($killedLive2Alone alone)"
    echo "Live3:       $killedLive3/$checkedLive3 ($killedLive3Alone alone)"
    echo "RegFile1:   $killedRegFile1/$checkedRegFile1 ($killedRegFile1Alone alone)"
    echo "Regfile2:   $killedRegFile2/$checkedRegFile2 ($killedRegFile2Alone alone)"
    echo "Regfile3:   $killedRegFile3/$checkedRegFile3 ($killedRegFile3Alone alone)"
    echo ""
    
    typeset -i i=1
    while  (( $i <= 32 ))
    do
        echo "Regfile4_$i:   " ${killedRegFile4[$i-1]}"/"${checkedRegFile4[$i-1]}" ("${killedRegFile4_Alone[$i-1]}" alone)"
        
        i=$i+1
    done
    echo ""
    i=1
    while  (( $i <= 32 ))
    do
        echo "Regfile5_$i:   " ${killedRegFile5[$i-1]}"/"${checkedRegFile5[$i-1]}" ("${killedRegFile5_Alone[$i-1]}" alone)"
        
        i=$i+1
    done
    echo ""
    i=1
    while  (( $i <= 32 ))
    do
        echo "Regfile6_$i:   " ${killedRegFile6[$i-1]}"/"${checkedRegFile6[$i-1]}" ("${killedRegFile6_Alone[$i-1]}" alone)"
        
        i=$i+1
    done
    echo ""
    i=1
    while  (( $i <= 32 ))
    do
        echo "Regfile7_$i:   " ${killedRegFile7[$i-1]}"/"${checkedRegFile7[$i-1]}" ("${killedRegFile7_Alone[$i-1]}" alone)"
        
        i=$i+1
    done
} > $1/results.log
