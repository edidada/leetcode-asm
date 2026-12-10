# 965. Univalued Binary Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/univalued-binary-tree/)

## 思路

显式栈遍历所有结点，检查值是否都等于根值。

## GAS 要点

- 期望值放在 esi 全程保留，栈放在 .bss。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
