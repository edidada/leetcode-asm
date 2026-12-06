# 2212. Maximum Points in an Archery Competition

[LeetCode](https://leetcode.com/problems/maximum-points-in-an-archery-competition/)

## 思路

一共只有 12 个计分区间，直接枚举 `0..4095` 的位掩码。若想拿下第 `i` 区，
Bob 至少要射 `aliceArrows[i] + 1` 支箭；算出每个掩码的总箭数与总得分，
在总箭数不超过 `numArrows` 的方案里取最高分。

确定方案后，把没用完的箭全部塞进已经拿下的某个区间（不影响胜负）；若一个
区间都没拿下，就全放进 0 区（0 分），保证用箭总数恰好等于 `numArrows`。

## 复杂度

- 时间：O(2^12 * 12)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
