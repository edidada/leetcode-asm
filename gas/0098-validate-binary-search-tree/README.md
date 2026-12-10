# 98. Validate Binary Search Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/validate-binary-search-tree/)

## 思路

递归传递 64 位开区间上下界，逐结点校验。

## GAS 要点

- movabsq $0x8000000000000000, %rsi 载入 INT64_MIN 作为初始下界。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(h)
