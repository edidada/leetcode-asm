# 264. Ugly Number II（GAS 版）

[LeetCode](https://leetcode.com/problems/ugly-number-ii/)

## 思路

三指针 DP：dp[i] = min(dp[p2]*2, dp[p3]*3, dp[p5]*5) 并同步推进指针。

## GAS 要点

- addl %edx, %esi 两次实现乘 3，避免再占一个乘法寄存器。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
