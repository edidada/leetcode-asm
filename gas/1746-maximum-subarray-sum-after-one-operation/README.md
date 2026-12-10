# 1746. Maximum Subarray Sum After One Operation（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-subarray-sum-after-one-operation/)

## 思路

两个状态 DP：dp0 表示还没用平方操作的最大子段和，dp1 表示已经用过。

## GAS 要点

- dp1 有三个来源：dp1+x、dp0+x*x、只取 x*x；负无穷用 0xC000000000000000 表示。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
