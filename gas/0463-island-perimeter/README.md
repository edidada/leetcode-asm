# 463. Island Perimeter（GAS 版）

[LeetCode](https://leetcode.com/problems/island-perimeter/)

## 思路

每个陆地格子先算 4 条边，再减去与上方、左方相邻陆地的重复边。

## GAS 要点

- 相邻行用 -8(%rdi,%rcx,8) 取，相邻列用 -4(%r8,%r10,4) 取。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(1)
