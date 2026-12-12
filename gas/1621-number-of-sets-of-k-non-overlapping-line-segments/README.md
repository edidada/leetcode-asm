# 1621. Number of Sets of K Non-Overlapping Line Segments（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-sets-of-k-non-overlapping-line-segments/)

## 思路

经典结论：答案是组合数 `C(n + k - 1, 2k)`。用滚动的一维 DP 求组合数（杨辉三角按行累加，`j` 从大到小或直接从 `min(i, 2k)` 往小加），每步对 1e9+7 取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(nk)
- 空间：O(k)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
