# 2133. Check if Every Row and Column Contains All Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-every-row-and-column-contains-all-numbers/)

## 思路

借助一个 1..n 的计数数组：先逐行检查，每个值必须在 1..n 且未出现过，然后再逐列做同样的检查（每检查一行/列前清空计数）。任何越界或重复都返回 `false`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)（静态计数数组）

