# 2073. Time Needed to Buy Tickets

[LeetCode](https://leetcode.com/problems/time-needed-to-buy-tickets/)

## 思路

按题意直接模拟队列：每一轮从队首到队尾，每个人只要还需要票就买一张，
时间加一。当第 `k` 个人买完（`tickets[k]` 变为 0）时立即结束。

## 复杂度

- 时间：O(n * tickets[k])
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
