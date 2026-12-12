# 840. Magic Squares In Grid（GAS 版）

[LeetCode](https://leetcode.com/problems/magic-squares-in-grid/)

## 思路

枚举每个 3x3 子方阵：先把 9 个数判为 1..9 且互不相同，再逐条检查 3 行、3 列、2 条对角线的和都为 15。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n)
- 空间：O(1)

