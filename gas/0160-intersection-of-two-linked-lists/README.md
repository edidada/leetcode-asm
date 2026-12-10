# 160. Intersection of Two Linked Lists（GAS 版）

[LeetCode](https://leetcode.com/problems/intersection-of-two-linked-lists/)

## 思路

走完自己的链表就切到对方起点，两指针走过相同总长后必在交点相遇。

## GAS 要点

- 保存两个头指针到 r8/r9，用 cmpq %rsi, %rdi 判相遇。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(m+n)
- 空间：O(1)
