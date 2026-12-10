# 896. Monotonic Array（GAS 版）

[LeetCode](https://leetcode.com/problems/monotonic-array/)

## 思路

同时维护递增与递减两个可能性标志。

## GAS 要点

- 出现上升清递减标志、出现下降清递增标志，最后 orl 判断。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
