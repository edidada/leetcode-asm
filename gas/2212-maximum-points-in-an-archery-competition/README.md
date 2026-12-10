# 2212. Maximum Points in an Archery Competition（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-points-in-an-archery-competition/)

## 思路

一共只有 12 个计分区间，直接枚举 `0..4095` 的位掩码。若想拿下第 `i` 区，
Bob 至少要射 `aliceArrows[i] + 1` 支箭；算出每个掩码的总箭数与总得分，
在总箭数不超过 `numArrows` 的方案里取最高分。

确定方案后，把没用完的箭全部塞进已经拿下的某个区间（不影响胜负）；若一个
区间都没拿下，就全放进 0 区（0 分），保证用箭总数恰好等于 `numArrows`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 位掩码用 btl 逐位判断。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(2^12 * 12)
- 空间：O(1)

