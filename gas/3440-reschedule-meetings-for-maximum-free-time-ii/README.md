# 3440. Reschedule Meetings for Maximum Free Time II（GAS 版）

[LeetCode](https://leetcode.com/problems/reschedule-meetings-for-maximum-free-time-ii/)

## 思路

最多移动一个会议。若移动会议 `i`，可以把它移到左右两段空闲的任意一端，使这两段空闲合并，得到 `gaps[i] + gaps[i+1]`；如果它的时长还能放进另一个空闲段，则它原来的整段区域都空闲，得到 `gaps[i] + duration[i] + gaps[i+1]`。

先构造 `gaps` 数组，再预处理前缀最大值和后缀最大值。对每个会议，用除去它相邻两段后的其它空闲段判断它能否完全移走，并取上述两种收益的最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
