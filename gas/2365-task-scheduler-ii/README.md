# 2365. Task Scheduler II（GAS 版）

[LeetCode](https://leetcode.com/problems/task-scheduler-ii/)

## 思路

按时间顺序模拟。用哈希表记录每个任务上一次执行的天数。

设当前天数为 `day`：

- 首次出现的任务：直接安排在 `day + 1`；
- 已经出现过的任务：最早只能在 `max(day + 1, last[task] + space + 1)` 执行，之后更新 `last[task]`。

因为任务编号可达 `10^9`，使用开放寻址哈希表存储键和值；值（天数）为 0 表示空槽。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

