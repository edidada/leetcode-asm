# 829. Consecutive Numbers Sum

[LeetCode](https://leetcode.com/problems/consecutive-numbers-sum/)

## 思路

整数 N 写成连续正整数之和的方案数，等于 N 的奇约数个数。把 N 的因子 2 全部除掉后，统计剩余数的约数个数即可。

## 复杂度

- 时间：O(√n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
