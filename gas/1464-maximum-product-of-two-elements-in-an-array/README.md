# 1464. Maximum Product of Two Elements in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-product-of-two-elements-in-an-array/)

## 思路

找出最大的两个数 a、b，答案就是 (a-1)*(b-1)。

## GAS 要点

- 一趟扫描同时维护最大值与次大值，最后各减一相乘。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
