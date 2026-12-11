# 2595. Number of Even and Odd Bits（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-even-and-odd-bits/)

## 思路

从最低位开始逐位检查 `n`，用位下标 `i` 判断该位属于偶数位还是奇数位。若当前位为 1，则对应计数器加一。返回静态数组 `[even, odd]` 并设置 `returnSize = 2`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

