# 1615. Maximal Network Rank（GAS 版）

[LeetCode](https://leetcode.com/problems/maximal-network-rank/)

## 思路

网络秩等于两点度数之和减去它们之间是否有边；统计度数并建邻接矩阵后枚举点对。

## GAS 要点

- 邻接矩阵用 128x128 字节数组，下标为 a*128+b；rep stosl 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 + e)
- 空间：O(n^2)
