# 856. Score of Parentheses（GAS 版）

[LeetCode](https://leetcode.com/problems/score-of-parentheses/)

## 思路

用栈模拟：遇到 `(` 压入 0；遇到 `)` 弹出一个值 `v`，若 `v == 0` 则该对贡献 1，否则贡献 `2v`，把它累加到新的栈顶（栈空则作为最终结果）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
