###################################################################
# File Name: 02.split.bam.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Tue 29 Oct 2024 02:49:46 PM CST
#=============================================================
#!/bin/bash
:>bam.list
for i in `cat list`
do
find ~/03.bam/03.shift/ -name "${i}.filter.shift.sort.bam" >> bam.list
done

mkdir -p log list.path coverage.output
split -d -l 3 bam.list ./list.path/bam.list.
