# 1137. N-th Tribonacci Number（GAS 版）

[LeetCode](https://leetcode.com/problems/n-th-tribonacci-number/)

## 思路

三项滚动迭代 Tn = Tn-1 + Tn-2 + Tn-3。

## GAS 要点

- leal (%rax,%rcx) 后 addl 第三项，三个寄存器轮转。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
