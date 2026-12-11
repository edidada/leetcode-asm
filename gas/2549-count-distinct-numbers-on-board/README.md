# 2549. Count Distinct Numbers on Board（GAS 版）

[LeetCode](https://leetcode.com/problems/count-distinct-numbers-on-board/)

## 思路

当 `n == 1` 时，桌面上只有 1 且无法再加入新数；当 `n >= 2` 时，经过操作最终 1 到 n-1 都会出现，答案为 `n - 1`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

