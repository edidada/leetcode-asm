# 120. Triangle（GAS 版）

[LeetCode](https://leetcode.com/problems/triangle/)

## 思路

自底向上一维滚动 DP：dp[j] += min(dp[j], dp[j+1])。

## GAS 要点

- (%rdi,%rdx,8) 按行取三角数组的行指针。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
