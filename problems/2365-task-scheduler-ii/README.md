# 2365. Task Scheduler II

[LeetCode](https://leetcode.com/problems/task-scheduler-ii/)

## 思路

按时间顺序模拟。用哈希表记录每个任务上一次执行的天数。

设当前天数为 `day`：

- 首次出现的任务：直接安排在 `day + 1`；
- 已经出现过的任务：最早只能在 `max(day + 1, last[task] + space + 1)` 执行，之后更新 `last[task]`。

因为任务编号可达 `10^9`，使用开放寻址哈希表存储键和值；值（天数）为 0 表示空槽。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
