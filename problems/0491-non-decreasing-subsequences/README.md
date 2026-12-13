# 491. Non-decreasing Subsequences

[LeetCode](https://leetcode.com/problems/non-decreasing-subsequences/)

## 思路

DFS 枚举所有子序列：每层从 `start` 向后挑元素，要求不小于路径末尾元素；同一层里同一个值只允许出现一次，用「值 + 偏移 100」的数组记录该层时间戳去重，避免生成重复序列。长度达到 2 时把当前路径复制进扁平缓冲区并记录列数。

## 复杂度

- 时间：O(2^n * n)
- 空间：O(2^n * n) 静态缓冲

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
