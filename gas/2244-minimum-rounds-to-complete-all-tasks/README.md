# 2244. Minimum Rounds to Complete All Tasks（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-rounds-to-complete-all-tasks/)

## 思路

同一难度只能整批完成，所以先把任务按难度排序，统计每种难度的任务数 `c`。
数量为 1 时无论怎样都无法完成，返回 -1；否则每轮完成 2 或 3 个，最少轮数
为 `ceil(c / 3) = (c + 2) / 3`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)（排序用的静态缓冲区）

