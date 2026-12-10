# 1185. Day of the Week（GAS 版）

[LeetCode](https://leetcode.com/problems/day-of-the-week/)

## 思路

Zeller 同余公式计算星期几，再复制对应名称。

## GAS 要点

- 名称表按 10 字节定长排布，imull \ 得到偏移。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
