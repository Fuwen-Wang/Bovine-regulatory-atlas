###################################################################
# File Name: get.mean.each.tissue.sh
# Author: Fuwen Wang
# mail: wangfuwen2016@nwafu.edu.cn
# Created Time: Thu 25 Jul 2024 07:24:11 PM CST
#=============================================================
#!/bin/bash
python3 get.mean.each.tissue.py merged.208.coverage.positive.quantile.txt \
        tissue.group.txt 208.quantile.mean.tissue.txt
