# 201. Bitwise AND of Numbers Range（GAS 版）

[LeetCode](https://leetcode.com/problems/bitwise-and-of-numbers-range/)

## 思路

左右端点不断右移求公共前缀，再左移复位。

## GAS 要点

- shll %cl, %eax 用 cl 作可变移位量。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)
