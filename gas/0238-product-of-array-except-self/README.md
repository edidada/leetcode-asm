# 238. Product of Array Except Self（GAS 版）

[LeetCode](https://leetcode.com/problems/product-of-array-except-self/)

## 思路

先用输出数组存前缀积，再从右往左乘后缀积，全程不用除法。

## GAS 要点

- imull (%rdi,%rcx,4), %eax 直接把内存操作数并入累乘。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
