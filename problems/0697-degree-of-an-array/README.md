# 697. Degree of an Array

[LeetCode](https://leetcode.com/problems/degree-of-an-array/)

## 思路

记录每个值的出现次数、首次和最后位置，找度数最大的最短子数组。

## 复杂度

- 时间：O(n + V)
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
