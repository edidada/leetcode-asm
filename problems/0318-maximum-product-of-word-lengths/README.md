# 318. Maximum Product of Word Lengths

[LeetCode](https://leetcode.com/problems/maximum-product-of-word-lengths/)

## 思路

每个单词压成一个 26 位掩码（`bts` 按字符置位），长度单独存；两层枚举，掩码相与为 0 时才可以把长度相乘更新最大值。

## 复杂度

- 时间：O(L + n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
