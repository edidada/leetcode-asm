# 867. Transpose Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/transpose-matrix/)

## 思路

输出矩阵共 `cols` 行、每行 `rows` 列，遍历原矩阵把 `m[i][j]` 写到 `out[j][i]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m * n)
- 空间：O(m * n)
