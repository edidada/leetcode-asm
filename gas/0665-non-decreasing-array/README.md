# 665. Non-decreasing Array（GAS 版）

[LeetCode](https://leetcode.com/problems/non-decreasing-array/)

## 思路

最多允许修改一个元素，遇到下降时按贪心决定改哪一侧。

## GAS 要点

- 用 -8/-4 位移回看前两个元素。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
