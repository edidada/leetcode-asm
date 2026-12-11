# 2807. Insert Greatest Common Divisors in Linked List（GAS 版）

[LeetCode](https://leetcode.com/problems/insert-greatest-common-divisors-in-linked-list/)

## 思路

遍历链表，对每一对相邻节点 `a`、`b`，用辗转相除法求出 `gcd(a->val, b->val)`，在 `a` 与 `b` 之间插入一个值为该 gcd 的新节点。为了不调用 libc，新节点从静态节点池中分配。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log V)
- 空间：O(n)

