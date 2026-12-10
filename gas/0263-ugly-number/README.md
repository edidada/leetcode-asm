# 263. Ugly Number（GAS 版）

[LeetCode](https://leetcode.com/problems/ugly-number/)

## 思路

不断除以 2、3、5，最后判断结果是否为 1。

## GAS 要点

- shrl \ 处理 2；divl 求 3/5 的商与余数。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
