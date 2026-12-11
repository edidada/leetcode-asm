# 2374. Node With Highest Edge Score（GAS 版）

[LeetCode](https://leetcode.com/problems/node-with-highest-edge-score/)

## 思路

按定义累加：`edges[j] == i` 时把下标 `j` 加到 `score[i]`。因为边数最多 `10^5`，分数可达 `10^10`，需要使用 64 位数组。

最后扫描一遍取最大分数；分数相同时取下标更小的节点（只在严格更大时更新即可）。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

