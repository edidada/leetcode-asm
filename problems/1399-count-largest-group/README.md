# 1399. Count Largest Group

[LeetCode](https://leetcode.com/problems/count-largest-group/)

## 思路

对 `1..n` 的每个数计算数位和，把数位和相同的数归为一组，用长度 37 的计数数组记录每组大小。最后统计「组大小等于最大组大小」的组数。

## 复杂度

- 时间：O(n * log n)（每个数计算数位和）
- 空间：O(1)（固定大小计数数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
