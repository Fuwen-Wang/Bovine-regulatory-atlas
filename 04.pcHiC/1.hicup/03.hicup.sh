###################################################################
# File Name: hicup.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Sun 14 Sep 2025 02:31:41 PM CST
#=============================================================
#!/bin/bash
sample=$1
~/software/HiCUP-0.9.2/hicup --config config/hicup_${sample}.conf
