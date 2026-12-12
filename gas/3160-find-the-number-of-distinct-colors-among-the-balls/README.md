# 3160. Find the Number of Distinct Colors Among the Balls（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-number-of-distinct-colors-among-the-balls/)

## 思路

需要实时维护每个球的颜色以及每种颜色被多少个球使用。由于球编号和颜色值都可能
很大，使用两个开放寻址哈希表：`ball -> color` 与 `color -> count`。
每次查询先撤销球的旧颜色，再写入新颜色，同时维护不同颜色的总数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：均摊 O(n)
- 空间：O(n)

