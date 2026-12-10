# 279. Perfect Squares（GAS 版）

[LeetCode](https://leetcode.com/problems/perfect-squares/)

## 思路

完全背包 DP：dp[i] = 1 + min(dp[i - j*j])。

## GAS 要点

- imull %r9d, %eax 得到 j^2，内层循环到 j*j > i 为止。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n*sqrt(n))
- 空间：O(n)
