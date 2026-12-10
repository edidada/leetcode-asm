# 2154. Keep Multiplying Found Values by Two（GAS 版）

[LeetCode](https://leetcode.com/problems/keep-multiplying-found-values-by-two/)

## 思路

用一个大小为 1001 的布尔集合记录 `nums` 中出现过的值。从 `original` 开始，只要该值仍在集合中就把 `original` 乘 2，直到它不再出现为止。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + log original)，值域很小时可视为 O(n)
- 空间：O(1)（固定大小静态集合）

