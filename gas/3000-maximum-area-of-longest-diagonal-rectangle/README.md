# 3000. Maximum Area of Longest Diagonal Rectangle（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-area-of-longest-diagonal-rectangle/)

## 思路

矩形对角线平方为 `w² + h²`。遍历所有矩形，优先保留对角线平方最大的；若对角线平方相同，则保留面积 `w * h` 更大的。全程用整数运算，避免浮点误差。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

