# 3206. Alternating Groups I（GAS 版）

[LeetCode](https://leetcode.com/problems/alternating-groups-i/)

## 思路

把数组视为环，枚举每个起点 `i`，检查 `colors[i]`、`colors[i+1]`、`colors[i+2]`（下标对 n 取模）是否两两不同，统计满足条件的窗口数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

