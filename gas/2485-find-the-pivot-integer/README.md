# 2485. Find the Pivot Integer（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-pivot-integer/)

## 思路

要求 `1 + 2 + ... + x = x + (x+1) + ... + n`。两边都包含 `x`，等价于 `x² = n(n+1)/2`。先计算总和，再从小到大枚举 `x`，若 `x²` 等于总和则返回 `x`；超过总和或枚举结束仍无解则返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

