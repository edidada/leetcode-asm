# 912. Sort an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/sort-an-array/)

## 思路

原地堆排序：先自底向上建大顶堆，再逐个把堆顶换到末尾。

## GAS 要点

- 下沉用 leal 1(%rax,%rax) 求左孩子，jnz 控制提取轮次。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)
