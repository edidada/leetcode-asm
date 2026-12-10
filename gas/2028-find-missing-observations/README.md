# 2028. Find Missing Observations（GAS 版）

[LeetCode](https://leetcode.com/problems/find-missing-observations/)

## 思路

先算剩余点数和，判断是否落在 n 到 6n 之间，再平均分配并把余数分给前若干次。

## GAS 要点

- 剩余和用 64 位；除法的商作为基数、余数决定有多少项加一。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(n)
