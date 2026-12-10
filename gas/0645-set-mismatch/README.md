# 645. Set Mismatch（GAS 版）

[LeetCode](https://leetcode.com/problems/set-mismatch/)

## 思路

统计 1..n 出现次数：出现两次的是重复值，出现零次的是缺失值。

## GAS 要点

- 结果数组写静态 2 元缓冲区。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
