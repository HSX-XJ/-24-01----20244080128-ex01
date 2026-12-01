#!/bin/bash
# 任务要求 1：开启错误处理
# set -e 的作用是：脚本里只要有任何一条命令报错（退出码非 0），脚本就立刻终止，不会带着错误继续往下跑。
set -e

# 任务要求 2：定义变量
input_text="mobydick.txt"
rows_file="rows.txt"
output_file="post_processing_file.txt"

# 清空（或创建）输出文件。注意这里不能用 set -e 会拦截的错误。
> "$output_file"

count=0

# 任务要求 3：逐行读取行号
# IFS= 和 -r 是 while read 的标配，用来保留行首尾的空格，并防止反斜杠转义。
while IFS= read -r line_num; do
    # 如果读到空行，跳过，防止 sed 报错
    if [ -z "$line_num" ]; then
        continue
    fi
    
    # 提取指定行，追加（>>）到输出文件。
    # sed -n "${line_num}p" 的意思是：不打印全部（-n），只打印第 line_num 行（p）
    sed -n "${line_num}p" "$input_text" >> "$output_file"
    
    # 计数器加 1
    count=$((count + 1))
done < "$rows_file"

# 打印最终统计结果
echo "脚本执行完毕！成功处理了 $count 行，结果已写入 $output_file"