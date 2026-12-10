# 26. Remove Duplicates from Sorted Array（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-duplicates-from-sorted-array/)

## 思路

快慢指针把不同元素依次写到数组前部。

## GAS 要点

- cmpl -4(%rdi,%rax,4), %edx 用负位移读取上一个已写入值。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
