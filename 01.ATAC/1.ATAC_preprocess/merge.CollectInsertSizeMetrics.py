# -*- encoding: utf-8 -*-
"""
@File:merge.CollectInsertSizeMetrics.py.py
@Time:2024/4/17 19:35
@Author:Fuwen Wang
@Contact:wangfuwen2016@nwafu.edu.cn
@Note:This is a script 4 merge output of picard
"""
import pandas as pd
import sys

if len(sys.argv) != 3:
    print("Usage: python script.py <file_names> <output>")
    exit(1)
file_names = sys.argv[1]
output = sys.argv[2]
# file_names = "D:\\PythonProject\\list"
# output = "D:\\PythonProject\\merge_insert_size.txt"

with open(file_names, "r") as f:
    file_names = f.read().splitlines()

merged_data = pd.DataFrame()
insert_size_series = pd.Series(range(1, 1001))
merged_data['insert_size'] = insert_size_series

for file in file_names:
    file_name = file.split(".")[0]
    df = pd.read_csv(file, sep="\t", skiprows=11, header=None)
    df.columns = ['insert_size', 'counts']
    df = df.rename(columns={'counts': f'{file_name}'})
    if merged_data.empty:
        merged_data = df
    else:
        merged_data = pd.merge(merged_data, df, on="insert_size", how="outer")
        # merged_data = pd.concat([merged_data, df], axis=1, join='outer')
merged_data.to_csv(output, sep="\t", index=False)
    # print(merged_data)