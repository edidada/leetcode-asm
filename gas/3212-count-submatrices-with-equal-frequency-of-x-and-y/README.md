# 3212. Count Submatrices With Equal Frequency of X and Y（GAS 版）

[LeetCode](https://leetcode.com/problems/count-submatrices-with-equal-frequency-of-x-and-y/)

## 思路

合法子矩阵必须包含左上角 `(0,0)`，所以只需枚举右下角 `(i,j)`，统计前缀矩阵中 X 与 Y 的数量。使用一行列前缀滚动更新，空间为 O(n)。若 X 数量大于 0 且等于 Y 数量，就计入答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(mn)
- 空间：O(n)

