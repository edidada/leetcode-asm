# 682. Baseball Game（GAS 版）

[LeetCode](https://leetcode.com/problems/baseball-game/)

## 思路

数组模拟栈并同步维护总分，处理 +、D、C 三种操作。

## GAS 要点

- 操作符判断用 cmpb 立即数（43/68/67），数字解析带符号。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
