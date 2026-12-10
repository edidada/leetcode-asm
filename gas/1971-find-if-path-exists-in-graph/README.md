# 1971. Find if Path Exists in Graph（GAS 版）

[LeetCode](https://leetcode.com/problems/find-if-path-exists-in-graph/)

## 思路

并查集合并每条边的两个端点，最后判断起点与终点是否同根。

## GAS 要点

- 查找时做路径减半压缩；父数组预分配 200005 项。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + e α(n))
- 空间：O(n)
