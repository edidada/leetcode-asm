# 1560. Most Visited Sector in a Circular Track（GAS 版）

[LeetCode](https://leetcode.com/problems/most-visited-sector-in-a-circular-track/)

## 思路

沿环逐段行走并统计每个扇区被访问的次数，最后收集访问次数最多的扇区。

## GAS 要点

- 段内顺时针推进，超过 n 时回绕到 1；起点单独计一次。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * rounds)
- 空间：O(n)
