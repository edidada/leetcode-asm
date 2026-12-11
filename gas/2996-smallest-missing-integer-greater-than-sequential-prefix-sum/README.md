# 2996. Smallest Missing Integer Greater Than Sequential Prefix Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-missing-integer-greater-than-sequential-prefix-sum/)

## 思路

先求最长的连续递增前缀（满足 `nums[i] == nums[i-1] + 1`）的元素和。然后用布尔集合标记数组中出现过的值，从该和开始向上寻找第一个没有出现过的整数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 值域)
- 空间：O(值域)

