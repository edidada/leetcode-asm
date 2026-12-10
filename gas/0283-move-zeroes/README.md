# 283. Move Zeroes（GAS 版）

[LeetCode](https://leetcode.com/problems/move-zeroes/)

## 思路

双指针把非零元素前移，再把尾部剩余位置清零。

## GAS 要点

- testl %edx, %edx + jz 判断零值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
