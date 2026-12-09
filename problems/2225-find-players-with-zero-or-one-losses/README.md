# 2225. Find Players With Zero or One Losses

[LeetCode](https://leetcode.com/problems/find-players-with-zero-or-one-losses/)

## 思路

用按编号索引的计数数组统计每人负场数与是否参赛，然后从 1 扫到上限，负场为 0 的进第一组、为 1 的进第二组，最后拼成两个子数组返回。

## 复杂度

- 时间：O(P + m)
- 空间：O(P)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
