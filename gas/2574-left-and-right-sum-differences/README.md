# 2574. Left and Right Sum Differences（GAS 版）

[LeetCode](https://leetcode.com/problems/left-and-right-sum-differences/)

## 思路

先求出整个数组的总和，然后从左到右遍历。遍历时维护左侧元素和 `left`，当前元素的右侧和等于 `total - left - nums[i]`，答案即为 `|left - right|`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（静态结果数组）

