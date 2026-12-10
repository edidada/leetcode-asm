# 453. Minimum Moves to Equal Array Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-moves-to-equal-array-elements/)

## 思路

总步数 = sum(nums) - min(nums) * n。

## GAS 要点

- 用 64 位累加避免溢出，cmovl 同步维护最小值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
