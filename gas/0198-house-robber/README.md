# 198. House Robber（GAS 版）

[LeetCode](https://leetcode.com/problems/house-robber/)

## 思路

两个滚动变量：cur = max(prev1, prev2 + nums[i])。

## GAS 要点

- leal (%rax,%r8), %r9d 求 prev2 + x，再 cmovl 取大。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
