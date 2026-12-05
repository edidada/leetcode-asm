# 441. Arranging Coins

[LeetCode](https://leetcode.com/problems/arranging-coins/)

## 思路

二分查找最大的 k，使 k * (k + 1) / 2 <= n。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
