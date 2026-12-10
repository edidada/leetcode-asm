# 1046. Last Stone Weight（GAS 版）

[LeetCode](https://leetcode.com/problems/last-stone-weight/)

## 思路

重量不超过 1000，用计数数组每轮取两个最大值相减后放回。

## GAS 要点

- .Lstone_take_max 复用取最大重量；差值用符号位技巧取绝对值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n * V)
- 空间：O(V)
