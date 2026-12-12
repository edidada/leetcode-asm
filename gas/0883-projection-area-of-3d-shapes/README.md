# 883. Projection Area of 3D Shapes（GAS 版）

[LeetCode](https://leetcode.com/problems/projection-area-of-3d-shapes/)

## 思路

俯视图统计非零格子数；正视图是每行最大值之和；侧视图是每列最大值之和，三者相加。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)
