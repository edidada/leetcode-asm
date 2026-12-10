# 2201. Count Artifacts That Can Be Extracted（GAS 版）

[LeetCode](https://leetcode.com/problems/count-artifacts-that-can-be-extracted/)

## 思路

`n <= 1000`，可以在 `(n+1) x (n+1)` 的静态网格上把被挖开的格子标 1，
再做一次二维前缀和。之后对每个矩形 artifact 用四个前缀和 O(1) 求出
其中被挖的格子数，等于矩形面积就说明整块都能被提取。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n² + digSize + artifactsSize)
- 空间：O(n²) 静态内存

