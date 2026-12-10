# 96. Unique Binary Search Trees（GAS 版）

[LeetCode](https://leetcode.com/problems/unique-binary-search-trees/)

## 思路

卡特兰数 DP：dp[i] = sum(dp[j] * dp[i-1-j])。

## GAS 要点

- imulq (%r8,%r10,8), %rax 直接用内存操作数参与乘法。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
