# 2428. Maximum Sum of an Hourglass（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-sum-of-an-hourglass/)

## 思路

枚举每个 3x3 子矩阵，按沙漏形状累加：第一行三格、第二行中间一格、第三行三格，取所有沙漏和的最大值。最大值初值设为 `INT_MIN` 以兼容负数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m · n)
- 空间：O(1)

