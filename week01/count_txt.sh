#!/bin/bash

# ============================================
# 脚本名称：count_txt.sh
# 功能说明：统计指定文件夹中 .txt 文件的数量
# mac需要 chmod +x count_txt.sh
# 使用方法：./count_txt.sh /path/to/folder
# ============================================

# 检查是否传入了参数（文件夹路径）
# $# 表示传入参数的个数，-ne 表示"不等于"
if [ $# -ne 1 ]; then
    echo "用法：$0 <文件夹路径>"
    echo "示例：$0 /home/user/documents"
    exit 1  # 退出码 1 表示参数错误
fi

# 获取用户传入的文件夹路径
TARGET_DIR="$1"

# 检查该路径是否存在
if [ ! -e "$TARGET_DIR" ]; then
    echo "错误：路径 '$TARGET_DIR' 不存在！"
    exit 2  # 退出码 2 表示路径不存在
fi

# 检查该路径是否是一个目录（而不是普通文件）
if [ ! -d "$TARGET_DIR" ]; then
    echo "错误：'$TARGET_DIR' 不是一个目录！"
    exit 3  # 退出码 3 表示不是目录
fi

# 关键修改：把传入的路径转换成绝对路径
# cd 进入该目录后执行 pwd，得到规范化后的完整路径
# $(...) 是命令替换，把命令的输出结果赋值给变量
REAL_PATH=$(cd "$TARGET_DIR" && pwd)

# 统计 .txt 文件的数量
# find 命令说明：
#   -name "*.txt"  ：匹配所有以 .txt 结尾的文件
#   -type f        ：只匹配普通文件（排除目录、符号链接等）
#   | wc -l        ：统计 find 输出的行数，即文件个数
TXT_COUNT=$(find "$TARGET_DIR" -name "*.txt" -type f | wc -l)

# 输出统计结果
echo "文件夹 '$REAL_PATH' 中共有 $TXT_COUNT 个 .txt 文件。"

# 退出码 0 表示脚本正常执行完毕
exit 0