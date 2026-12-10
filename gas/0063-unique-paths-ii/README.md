# 63. Unique Paths II（GAS 版）

[LeetCode](https://leetcode.com/problems/unique-paths-ii/)

## 思路

一维滚动 DP，遇到障碍格把路径数置 0。

## GAS 要点

- cmpl $0, (%r11,%r9,4) 借助行指针检测障碍。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(n)
