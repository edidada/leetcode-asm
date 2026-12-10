# 1953. Maximum Number of Weeks for Which You Can Work（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-weeks-for-which-you-can-work/)

## 思路

设总和 total、最大值 mx，若 mx 大于其余之和加一则答案为 2*(total-mx)+1，否则全部可完成。

## GAS 要点

- 总和与最大值用 64 位；比较时把 rest+1 与 mx 对齐。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
