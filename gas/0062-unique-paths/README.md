# 62. Unique Paths（GAS 版）

[LeetCode](https://leetcode.com/problems/unique-paths/)

## 思路

一维滚动 DP，dp[j] += dp[j-1]。

## GAS 要点

- addl (%r8,%r10,4), %eax 直接把左邻值累加进寄存器。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(n)
