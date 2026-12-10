# 75. Sort Colors（GAS 版）

[LeetCode](https://leetcode.com/problems/sort-colors/)

## 思路

荷兰国旗三指针原地划分 0/1/2。

## GAS 要点

- (%rdi,%r8,4) 与 (%rdi,%r9,4) 完成 0 区与当前元素的交换。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
