# 1672. Richest Customer Wealth（GAS 版）

[LeetCode](https://leetcode.com/problems/richest-customer-wealth/)

## 思路

逐行求和并维护最大值。

## GAS 要点

- 行指针从指针数组取，列数从列宽数组取；最大值用 cmovl 更新。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(1)
