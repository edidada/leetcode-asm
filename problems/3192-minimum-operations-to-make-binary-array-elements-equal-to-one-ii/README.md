# 3192. Minimum Operations to Make Binary Array Elements Equal to One II

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-binary-array-elements-equal-to-one-ii/)

## 思路

一次操作翻转一个后缀。扫描时只需维护当前后缀被翻转的奇偶性，若 `nums[i] ^ parity` 为 0，则再做一次后缀翻转。该贪心每个位置最多翻转一次，因此最优。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
