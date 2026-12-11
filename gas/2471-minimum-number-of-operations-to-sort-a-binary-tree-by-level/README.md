# 2471. Minimum Number of Operations to Sort a Binary Tree by Level（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-sort-a-binary-tree-by-level/)

## 思路

按层 BFS，收集每层的节点值。对一层而言，把当前位置映射到该值在有序序列中的
位置，可以得到一个置换；把置换排好所需的最少交换次数为

```
该层元素个数 - 置换环个数
```

层内排序使用自底向上归并排序，避免递归。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

