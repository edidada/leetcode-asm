# 1913. Maximum Product Difference Between Two Pairs

[LeetCode](https://leetcode.com/problems/maximum-product-difference-between-two-pairs/)

## 思路

要使 `(a * b) - (c * d)` 最大，只需让 `a * b` 取最大的两个数，`c * d` 取最小的两个数。
一次遍历同时维护最大的两个数和最小的两个数，最后作差。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
