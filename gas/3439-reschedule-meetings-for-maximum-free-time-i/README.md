# 3439. Reschedule Meetings for Maximum Free Time I（GAS 版）

[LeetCode](https://leetcode.com/problems/reschedule-meetings-for-maximum-free-time-i/)

## 思路

相邻会议之间（以及事件窗口首尾）共有 `n + 1` 段空闲时间。移动 `k` 个会议等价于把这些会议两侧的空闲段拼在一起，因此最多能合并 `k + 1` 段连续空闲时间。

构造 `gaps` 数组后，用长度为 `k + 1` 的滑动窗口求最大和。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
