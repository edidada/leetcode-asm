# 2816. Double a Number Represented as a Linked List（GAS 版）

[LeetCode](https://leetcode.com/problems/double-a-number-represented-as-a-linked-list/)

## 思路

链表高位在前，不方便直接处理进位。先反转链表，从最低位开始逐位乘 2 并加上进位，写回当前位；若处理完后还有进位，就在尾部追加一个值为进位的新节点。最后再反转一次恢复高位在前。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（只额外使用一个进位节点）

