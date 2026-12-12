# 1353. Maximum Number of Events That Can Be Attended（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-number-of-events-that-can-be-attended/)

## 思路

事件天数为 `[1, 100000]`，可以按天推进：

1. 用桶把每个事件挂到它「开始的那一天」；链表 `next` 串起同一天开始的多个事件。
2. 同时维护一个按「结束日」的最小堆。每天先把当天开始的事件全部入堆，再把结束日已经小于今天的堆顶丢掉。
3. 堆非空就取堆顶（结束最早的那个）参加，计数加一。

抢先处理结束早的事件是贪心的关键：晚结束的事件留到后面还有机会，早结束的今天不参加就作废了。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n + D) log n)
- 空间：O(n + D)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
