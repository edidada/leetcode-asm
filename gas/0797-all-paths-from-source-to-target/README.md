# 797. All Paths From Source to Target（GAS 版）

[LeetCode](https://leetcode.com/problems/all-paths-from-source-to-target/)

## 思路

在 DAG 上做 DFS，把经过的结点写进定长路径数组；走到 `n-1` 时把当前路径复制一份放进结果。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(路径数量×n)
- 空间：O(n) 递归 + 结果

