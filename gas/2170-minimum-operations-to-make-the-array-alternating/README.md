# 2170. Minimum Operations to Make the Array Alternating（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-the-array-alternating/)

## 思路

最终数组的偶数下标必须全部等于某个值 `X`，奇数下标必须全部等于另一个值 `Y`，且 `X != Y`。分别统计偶数下标和奇数下标上各值的出现次数，并找出各自出现最多的两个值。

- 若两边的第一名不同，直接保留两个第一名；
- 若相同，则要么把偶数边改成它的第二名，要么把奇数边改成它的第二名，取代价较小者。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)，`V = 100001`
- 空间：O(V)

