# 第 1 周 · 命令行与 Git

截止：2026-12-09 23:59（北京时间）

## 要交什么

一个 shell 脚本：统计某个文件夹里有多少个 `.txt` 文件。

- 脚本文件放在这里，比如 `count_txt.sh`
- 在下面写清楚怎么运行、运行结果是什么

## 我的说明
功能说明：统计指定文件夹中 .txt 文件的数量
mac需要 chmod +x count_txt.sh
使用方法：./count_txt.sh /path/to/folder
find 命令说明：
   -name "*.txt"  ：匹配所有以 .txt 结尾的文件
   -type f        ：只匹配普通文件（排除目录、符号链接等）
   | wc -l        ：统计 find 输出的行数，即文件个数
