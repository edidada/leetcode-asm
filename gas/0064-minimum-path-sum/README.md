# 64. Minimum Path Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-path-sum/)

## 思路

一维滚动 DP 取上方与左方较小值再加当前格。

## GAS 要点

- (%r8) 即首列（无位移寻址），pge/jge 决定是否替换较小值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(n)
