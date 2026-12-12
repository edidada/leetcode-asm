# 1727. Largest Submatrix With Rearrangements（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-submatrix-with-rearrangements/)

## 思路

列可以任意重排，所以每行只需知道自己这一列上方（含本行）连续 1 的高度。从底往上维护高度，然后按高度降序排序：若前 `j+1` 列高度都不小于 `h`，就能形成 `h * (j+1)` 的矩形。排序用计数排序（高度 ≤ rows）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(rows·cols)
- 空间：O(cols)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
