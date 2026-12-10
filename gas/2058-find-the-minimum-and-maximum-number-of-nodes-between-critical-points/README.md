# 2058. Find the Minimum and Maximum Number of Nodes Between Critical Points（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-minimum-and-maximum-number-of-nodes-between-critical-points/)

## 思路

遍历链表记录所有局部极值点下标，相邻距离的最小值即答案最小值，首尾极值点距离为最大值。

## GAS 要点

- 需要前驱、当前、后继三个值；极值点少于两个时返回 -1,-1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
