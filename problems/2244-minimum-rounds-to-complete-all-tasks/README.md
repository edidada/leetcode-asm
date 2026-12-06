# 2244. Minimum Rounds to Complete All Tasks

[LeetCode](https://leetcode.com/problems/minimum-rounds-to-complete-all-tasks/)

## 思路

同一难度只能整批完成，所以先把任务按难度排序，统计每种难度的任务数 `c`。
数量为 1 时无论怎样都无法完成，返回 -1；否则每轮完成 2 或 3 个，最少轮数
为 `ceil(c / 3) = (c + 2) / 3`。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)（排序用的静态缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
