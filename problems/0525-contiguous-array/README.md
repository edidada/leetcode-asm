# 525. Contiguous Array

[LeetCode](https://leetcode.com/problems/contiguous-array/)

## 思路

把 0 当作 -1，问题变成“前缀和相等的最远下标差”。用数组记录每个前缀和值首次出现的下标（偏移 numsSize 处理负数），扫一遍取最大距离。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。