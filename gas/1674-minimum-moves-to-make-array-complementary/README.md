# 1674. Minimum Moves to Make Array Complementary（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-moves-to-make-array-complementary/)

## 思路

首尾配对，每对目标和为 s 时代价为 0、1 或 2 次，用差分数组统计每个 s 的总代价取最小。

## GAS 要点

- 先将每对排序使 a 不大于 b，再在四个边界处做差分加减；前缀和从 2 开始扫到 2*limit。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + limit)
- 空间：O(limit)
