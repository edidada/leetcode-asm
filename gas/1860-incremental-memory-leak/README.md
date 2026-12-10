# 1860. Incremental Memory Leak（GAS 版）

[LeetCode](https://leetcode.com/problems/incremental-memory-leak/)

## 思路

按秒模拟：每轮把当前秒数分配给剩余内存较多的内存条，两块都不够时结束。

## GAS 要点

- 比较时用不小于，保证相等时优先分配给 memory1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(sqrt(m1+m2))
- 空间：O(1)
