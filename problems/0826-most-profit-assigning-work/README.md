# 826. Most Profit Assigning Work

[LeetCode](https://leetcode.com/problems/most-profit-assigning-work/)

## 思路

难度上限只有 1e5，用桶代替排序：`best[d]` 记录难度恰为 `d` 的最大利润，再沿难度从小到大做前缀最大值，`best[d]` 即「能力 d 能拿到的最大利润」。最后一个工人累加即可。

## 复杂度

- 时间 O(n + maxDifficulty + m)，空间 O(maxDifficulty)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
