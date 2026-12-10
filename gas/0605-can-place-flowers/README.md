# 605. Can Place Flowers（GAS 版）

[LeetCode](https://leetcode.com/problems/can-place-flowers/)

## 思路

贪心：当前位置与左右相邻都为空就种花。

## GAS 要点

- 左右相邻用 -4/+4 位移判断，边界单独处理。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
