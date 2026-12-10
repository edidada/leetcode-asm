# 338. Counting Bits（GAS 版）

[LeetCode](https://leetcode.com/problems/counting-bits/)

## 思路

result[i] = result[i >> 1] + (i & 1)。

## GAS 要点

- shrl \ 求半值下标，andl \ 取最低位。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
