# 2037. Minimum Number of Moves to Seat Everyone（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-moves-to-seat-everyone/)

## 思路

两列数都排序后一一对应，由绝对值和的不等式可知这样总位移最小；统计逐位差的绝对值即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)（插入排序，n ≤ 100）
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
