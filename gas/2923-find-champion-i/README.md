# 2923. Find Champion I（GAS 版）

[LeetCode](https://leetcode.com/problems/find-champion-i/)

## 思路

`grid[i][j] == 1` 表示队伍 `i` 强于队伍 `j`。冠军必须强于其他所有队伍，因此冠军那一行除对角线的 0 外应全部为 1，也就是该行 1 的个数等于 `n - 1`。逐行检查并返回满足条件的行号。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

