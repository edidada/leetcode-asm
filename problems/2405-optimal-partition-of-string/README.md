# 2405. Optimal Partition of String

[LeetCode](https://leetcode.com/problems/optimal-partition-of-string/)

## 思路

贪心扫描字符串，用一个 26 位掩码记录当前子串中出现过的字符。遇到重复字符时立刻结束当前子串并新开一段，同时把该字符放入新段的掩码。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
