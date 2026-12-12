# 3113. Find the Number of Subarrays Where Boundary Elements Are Maximum（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-number-of-subarrays-where-boundary-elements-are-maximum/)

## 思路

单调栈。栈里只保留在当前位置仍可能成为某个子数组最大值且等于首尾的元素值，以及该值连续出现的计数。扫描到 x 时弹出所有比 x 小的值；若栈顶等于 x，则计数加一（x 延续同一段），答案加上计数；否则压入 (x,1)，答案加一。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.

