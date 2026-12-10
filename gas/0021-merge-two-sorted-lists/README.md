# 21. Merge Two Sorted Lists（GAS 版）

[LeetCode](https://leetcode.com/problems/merge-two-sorted-lists/)

## 思路

栈上哑结点 + 尾指针，依次挂接较小结点后接上剩余链。

## GAS 要点

- subq $16, %rsp 在栈上构造哑结点，返回前 addq $16, %rsp 恢复。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(m+n)
- 空间：O(1)
