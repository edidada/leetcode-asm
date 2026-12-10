# 1944. Number of Visible People in a Queue（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-visible-people-in-a-queue/)

## 思路

从右向左维护单调递减栈，弹出比自己矮的人并计数，若栈非空还能看到第一个不矮于自己的人。

## GAS 要点

- 栈中存高度，答案写回同下标；每人只入栈出栈一次。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
