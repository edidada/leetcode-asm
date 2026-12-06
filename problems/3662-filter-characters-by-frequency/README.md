# 3662. Filter Characters by Frequency

[LeetCode](https://leetcode.com/problems/filter-characters-by-frequency/)

## 思路

先统计 26 个字母的出现次数，再按原顺序保留出现次数小于 k 的字符。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
