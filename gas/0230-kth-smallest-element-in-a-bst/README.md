# 230. Kth Smallest Element in a BST（GAS 版）

[LeetCode](https://leetcode.com/problems/kth-smallest-element-in-a-bst/)

## 思路

中序计数遍历，计数到 k 即锁定答案。

## GAS 要点

- 计数器/结果/k 都放在 .bss，用 kb_k(%rip) 读取。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(k)
- 空间：O(h)
