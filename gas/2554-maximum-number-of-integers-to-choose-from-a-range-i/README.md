# 2554. Maximum Number of Integers to Choose From a Range I（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-integers-to-choose-from-a-range-i/)

## 思路

用布尔数组标记 `[1, n]` 中出现在 `banned` 里的数。然后从 1 到 n 贪心选择：能选就选（选更小的数对总和更有利），一旦加入后总和超过 `maxSum` 就停止。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + |banned|)
- 空间：O(n)

