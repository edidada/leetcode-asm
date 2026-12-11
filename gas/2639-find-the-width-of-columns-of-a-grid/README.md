# 2639. Find the Width of Columns of a Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-width-of-columns-of-a-grid/)

## 思路

对每一列遍历所有行，计算每个数字的显示宽度：负数先取绝对值并额外计一位负号，再不断除以 10 统计位数。取该列的最大宽度存入静态结果数组。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m * n * log V)，V 为元素绝对值
- 空间：O(n)（静态结果数组）

