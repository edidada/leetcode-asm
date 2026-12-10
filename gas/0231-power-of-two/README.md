# 231. Power of Two（GAS 版）

[LeetCode](https://leetcode.com/problems/power-of-two/)

## 思路

n > 0 且 n & (n - 1) == 0。

## GAS 要点

- leal -1(%rdi), %eax 后 testl 判零。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
