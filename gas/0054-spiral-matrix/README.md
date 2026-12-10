# 54. Spiral Matrix（GAS 版）

[LeetCode](https://leetcode.com/problems/spiral-matrix/)

## 思路

边界收缩依次走完上、右、下、左四条边。

## GAS 要点

- movq (%r13,%rbx,8), %rax 先取行指针，再用 (%rax,%rcx,4) 取元素；top/bottom/left/right 存在栈上。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(m*n)
