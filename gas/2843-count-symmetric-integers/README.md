# 2843. Count Symmetric Integers（GAS 版）

[LeetCode](https://leetcode.com/problems/count-symmetric-integers/)

## 思路

枚举 `[low, high]` 中的每个整数，把它的数字从低位到高位拆到栈上。如果位数是奇数，直接跳过；否则分别求前一半和后一半的数字和，相等则答案加一。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((high - low) log high)
- 空间：O(log high)

