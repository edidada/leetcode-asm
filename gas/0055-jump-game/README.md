# 55. Jump Game（GAS 版）

[LeetCode](https://leetcode.com/problems/jump-game/)

## 思路

贪心维护当前能到达的最远下标。

## GAS 要点

- 纯整数比较与条件跳转，无额外内存访问。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
