# 2651. Calculate Delayed Arrival Time

[LeetCode](https://leetcode.com/problems/calculate-delayed-arrival-time/)

## 思路

推迟后的时间是 `arrivalTime + delayedTime`，24 小时制下对 24 取模即可。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
