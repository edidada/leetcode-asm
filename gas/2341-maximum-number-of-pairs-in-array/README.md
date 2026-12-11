# 2341. Maximum Number of Pairs in Array（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-pairs-in-array/)

## 思路

用计数数组记录 0..100 每个值出现的次数。每个值的配对数为其出现次数除以 2，剩余数为出现次数对 2 取余。最后把总对数和总剩余数写入静态数组返回。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + V)，V 为值域大小（101）
- 空间：O(V)

