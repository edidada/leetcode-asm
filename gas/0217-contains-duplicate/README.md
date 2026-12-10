# 217. Contains Duplicate（GAS 版）

[LeetCode](https://leetcode.com/problems/contains-duplicate/)

## 思路

开放寻址哈希表，乘法散列落到 2^20 槽位后线性探测。

## GAS 要点

- rep stosb 清占用位图；movabsq 载入 64 位散列常数。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
