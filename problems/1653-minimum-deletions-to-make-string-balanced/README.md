# 1653. Minimum Deletions to Make String Balanced

[LeetCode](https://leetcode.com/problems/minimum-deletions-to-make-string-balanced/)

## 思路

平衡字符串中不存在 `"ba"` 子序列，即所有 `'a'` 都在所有 `'b'` 之前。
从左到右扫描，维护已经出现的 `'b'` 数量和尚未处理的 `'a'` 数量。遇到
`'a'` 时，可以选择删除它，或删除它左侧的所有 `'b'`，取两种代价的较小值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
