# 2432. The Employee That Worked on the Longest Task（GAS 版）

[LeetCode](https://leetcode.com/problems/the-employee-that-worked-on-the-longest-task/)

## 思路

日志按 `leaveTime` 升序排列。每条日志的工作时长为当前 `leaveTime` 减去上一条的 `leaveTime`（第一条从 0 开始）。遍历日志维护最大时长；时长相等时选择更小的员工编号。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

