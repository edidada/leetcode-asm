# 3020. Find the Maximum Number of Elements in Subset（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-maximum-number-of-elements-in-subset/)

## 思路

合法子集可以排列成 `[x, x^2, x^4, ..., x^4, x^2, x]` 的回文形式。排序后统计每个值出现次数，对每个不同的 `x` 沿平方链向上走：中间层需要两个元素才能继续，峰值只需要一个元素。`x = 1` 特殊处理，取不超过出现次数的最大奇数。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n + n log n log log V)
- 空间：O(1)

