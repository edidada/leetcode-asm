# 58. Length of Last Word（GAS 版）

[LeetCode](https://leetcode.com/problems/length-of-last-word/)

## 思路

先走到串尾，跳过尾部空格，再向前数最后一个单词。

## GAS 要点

- cmpb $32, (%rdi,%rcx) 判断空格，js 处理下标越界。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
