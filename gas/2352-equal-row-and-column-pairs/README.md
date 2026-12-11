# 2352. Equal Row and Column Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/equal-row-and-column-pairs/)

## 思路

枚举所有行 `r` 和列 `c`，逐元素比较 `grid[r][k]` 与 `grid[k][c]`。全部相等则这一对行/列匹配，答案加一。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

