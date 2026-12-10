# 42. Trapping Rain Water（GAS 版）

[LeetCode](https://leetcode.com/problems/trapping-rain-water/)

## 思路

双指针维护左右最大高度，每步结算较矮一侧的积水。

## GAS 要点

- subl 求出水位差后直接 addl 累加到 eax。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
