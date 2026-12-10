# 274. H-Index（GAS 版）

[LeetCode](https://leetcode.com/problems/h-index/)

## 思路

计数排序统计引用次数频次，再从高到低累加论文数找临界点。

## GAS 要点

- 超过 n 的引用次数按 n 归并，避免计数表越界。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
