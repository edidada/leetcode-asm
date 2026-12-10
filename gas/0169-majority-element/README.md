# 169. Majority Element（GAS 版）

[LeetCode](https://leetcode.com/problems/majority-element/)

## 思路

Boyer-Moore 投票：不同元素互相抵消，剩下的即多数元素。

## GAS 要点

- count 归零时直接换候选，无需额外内存。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
