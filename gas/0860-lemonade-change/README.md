# 860. Lemonade Change（GAS 版）

[LeetCode](https://leetcode.com/problems/lemonade-change/)

## 思路

贪心找零：优先 10 + 5，其次三张 5。

## GAS 要点

- 用两个计数器分别维护 5 元与 10 元张数。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
