# 110. Balanced Binary Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/balanced-binary-tree/)

## 思路

后序递归返回高度，失衡时返回 -1 作为标记向上短路。

## GAS 要点

- 取绝对值用 sarl \ 得到符号位后 xor/sub 实现。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
