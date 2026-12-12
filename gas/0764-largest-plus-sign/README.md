# 764. Largest Plus Sign（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-plus-sign/)

## 思路

先把雷格置 0、其余置 1；然后分别从左、右、上、下四个方向做一次"当前格 = min(当前格, 邻居 + 1)"的 DP。四遍之后每格的值就是以其为中心的十字最大臂长，取全局最大值返回。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n^2)

