# 84. Largest Rectangle in Histogram（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-rectangle-in-histogram/)

## 思路

单调递增栈，末尾追加高度 0 的哨兵结算全部栈内元素。

## GAS 要点

- -4(%r8,%r9,4) 读栈顶下标；宽度为 i - stack.top - 1，栈空时宽度为 i。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
