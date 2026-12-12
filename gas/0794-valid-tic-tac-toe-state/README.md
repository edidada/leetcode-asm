# 794. Valid Tic-Tac-Toe State（GAS 版）

[LeetCode](https://leetcode.com/problems/valid-tic-tac-toe-state/)

## 思路

先统计 X 与 O 的数量：必须满足 `X == O` 或 `X == O+1`。再判断 8 条线：X 赢则要求 X 比 O 多 1 且 O 未赢；O 赢则要求数量相等且 X 未赢。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

