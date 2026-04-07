# -*- encoding: utf-8 -*-
"""
@File:get.mean.each.tissue.py
@Time:2024/6/29 下午10:01
@Author:Fuwen Wang
@Contact:wangfuwen2016@nwafu.edu.cn
Usage: python script.py peak_matrix group_file output_file
"""
import pandas as pd
import sys

input_file = sys.argv[1]
group_file = sys.argv[2]
output_file = sys.argv[3]
peak_matrix = pd.read_table(input_file, header=0)
group = pd.read_table(group_file, header=0)

peak_matrix['Pos'] = peak_matrix.iloc[:, 0].astype(str) + '_' + \
                           peak_matrix.iloc[:, 1].astype(str) + '_' + \
                           peak_matrix.iloc[:, 2].astype(str)
peak_matrix.set_index('Pos', inplace=True)

peak_matrix = peak_matrix.iloc[:, 5:]

result_matrix = pd.DataFrame(index=peak_matrix.index)


for tissue in group['Tissue'].unique():
    samples_in_tissue = group[group['Tissue'] == tissue]['Sample']
    tissue_expression = peak_matrix[samples_in_tissue]
    tissue_mean = tissue_expression.mean(axis=1)
    result_matrix[tissue] = tissue_mean

#output_file = "C:/Users/wangf_t89lqjq/Desktop/CHJ/ATAC/peak_in_states/Tau_index/mean_expression_matrix.txt"
result_matrix.to_csv(output_file, sep='\t', index=True)
