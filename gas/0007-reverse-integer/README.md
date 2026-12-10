# 7. Reverse Integer（GAS 版）

[LeetCode](https://leetcode.com/problems/reverse-integer/)

## 思路

用 64 位累加器逐位反转，最后与 int32 上下界比较判断溢出。

## GAS 要点

- cqto 配合 idivq %r10 做有符号除法；imulq $10, %r9, %r9 为三操作数乘。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(log x)
- 空间：O(1)
