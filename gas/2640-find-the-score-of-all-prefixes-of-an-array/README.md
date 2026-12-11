# 2640. Find the Score of All Prefixes of an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-score-of-all-prefixes-of-an-array/)

## 思路

扫描数组，维护前缀最大值 `mx`。当前位置的 `convert[i] = nums[i] + mx`，把 `convert[i]` 累加到总分并写入结果。使用 64 位累加避免溢出。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（结果数组）

