# 1717. Maximum Score From Removing Substrings（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-score-from-removing-substrings/)

## 思路

贪心先删价值更高的子串，用栈线性删除，再在剩余字符上删另一种。

## GAS 要点

- 两趟共用同一个栈缓冲区：第一趟边扫边压栈，第二趟原地读写压缩。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
