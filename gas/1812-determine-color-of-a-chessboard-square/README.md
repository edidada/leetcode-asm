# 1812. Determine Color of a Chessboard Square（GAS 版）

[LeetCode](https://leetcode.com/problems/determine-color-of-a-chessboard-square/)

## 思路

把列字母与行数字都映射成 0..7，两者之和为奇数时是白格。

## GAS 要点

- 只需两次减法和一次按位与。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
