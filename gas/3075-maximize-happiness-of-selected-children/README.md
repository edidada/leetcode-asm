# 3075. Maximize Happiness of Selected Children（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-happiness-of-selected-children/)

## 思路

每次选走一个孩子后，剩下的孩子快乐值都减 1，所以越早选越划算：按快乐值降序排，第 i 个（从 0 开始）被选中时实际贡献是 `max(h - i, 0)`。取前 k 个累加。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.

