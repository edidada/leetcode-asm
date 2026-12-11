# 2236. Root Equals Sum of Children（GAS 版）

[LeetCode](https://leetcode.com/problems/root-equals-sum-of-children/)

## 思路

读取左右子结点的 val，判断它们的和是否等于根结点的 val。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

