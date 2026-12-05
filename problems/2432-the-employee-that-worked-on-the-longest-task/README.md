# 2432. The Employee That Worked on the Longest Task

[LeetCode](https://leetcode.com/problems/the-employee-that-worked-on-the-longest-task/)

## 思路

日志按 `leaveTime` 升序排列。每条日志的工作时长为当前 `leaveTime` 减去上一条的 `leaveTime`（第一条从 0 开始）。遍历日志维护最大时长；时长相等时选择更小的员工编号。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
