# 643. Maximum Average Subarray I（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-average-subarray-i/)

## 思路

定长滑动窗口维护窗口和，取最大和再除以 k。

## GAS 要点

- cvtsi2sdq/cvtsi2sdl 转浮点后 divsd 求平均。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
