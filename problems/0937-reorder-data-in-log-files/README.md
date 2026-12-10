# 937. Reorder Data in Log Files

[LeetCode](https://leetcode.com/problems/reorder-data-in-log-files/)

## 思路

先按「空格后第一个字符是否为数字」把日志分成字母日志和数字日志；字母日志用自定义比较（先比内容，内容相同比标识符）做选择排序，数字日志保持原序接在后面。

## 复杂度

- 时间：O(n²·len)（n ≤ 100，实际足够）
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
