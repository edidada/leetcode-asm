# 1653. Minimum Deletions to Make String Balanced（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-deletions-to-make-string-balanced/)

## 思路

扫描时维护左侧 b 的数量与右侧剩余 a 的数量，对每个 a 比较删它还是删左侧全部 b。

## GAS 要点

- 初始答案设为删除所有 a；每遇到一个 a 就把它从右侧计数中移除。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
