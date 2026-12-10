# 657. Robot Return to Origin（GAS 版）

[LeetCode](https://leetcode.com/problems/robot-return-to-origin/)

## 思路

统计水平、垂直位移，最终都为 0 即回到原点。

## GAS 要点

- 'U'/'D'/'L'/'R' 用 ASCII 数值（85/68/76/82）比较。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
