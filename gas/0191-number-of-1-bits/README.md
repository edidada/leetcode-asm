# 191. Number of 1 Bits（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-1-bits/)

## 思路

n &= n - 1 每次消掉最低位的 1，计数即为答案。

## GAS 要点

- leal -1(%rdi), %edx 后 andl 完成自消除。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(k)
- 空间：O(1)
