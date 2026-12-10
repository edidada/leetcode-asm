# 1913. Maximum Product Difference Between Two Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-product-difference-between-two-pairs/)

## 思路

答案为最大的两个数之积减去最小的两个数之积，一遍扫描同时维护这四个数。

## GAS 要点

- 最大两值与最小两值各自用两次比较更新，互不干扰。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
