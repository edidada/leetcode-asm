# 621. Task Scheduler

[LeetCode](https://leetcode.com/problems/task-scheduler/)

## 思路

统计 26 个字母的出现次数，设最大频次为 `maxf`、达到最大频次的任务种数为 `cnt`。把最高频任务排成 `maxf` 行，行间至少隔 n 个空位，最短长度为 `(maxf-1)*(n+1)+cnt`；若其余任务足以填满所有空隙，则答案就是任务总数，故结果取二者较大值。

## 复杂度

- 时间：O(tasksSize)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
