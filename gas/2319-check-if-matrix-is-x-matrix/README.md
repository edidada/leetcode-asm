# 2319. Check if Matrix Is an X-Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-matrix-is-x-matrix/)

## 思路

遍历整个矩阵。若位置在主对角线（`r == c`）或副对角线（`r + c == n - 1`）上，值必须非零；否则值必须为零。发现任一不满足的情况立即返回 `false`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

