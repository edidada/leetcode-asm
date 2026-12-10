# 213. House Robber II（GAS 版）

[LeetCode](https://leetcode.com/problems/house-robber-ii/)

## 思路

环形拆成两段线性 DP：[0, n-1) 与 [1, n)。

## GAS 要点

- .Lrob_line 接收 (nums, lo, hi) 三个参数复用同一段逻辑。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
