# 2580. Count Ways to Group Overlapping Ranges（GAS 版）

[LeetCode](https://leetcode.com/problems/count-ways-to-group-overlapping-ranges/)

## 思路

把区间按左端点排序，然后线性合并所有相交（含端点接触）的区间，得到 `g` 个互不重叠的组。

每个组必须整体分到第一段或第二段，彼此独立，因此方案数为 `2^g`，对 `1e9+7` 取模（快速幂）。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)（复制一份指针数组用于排序）

