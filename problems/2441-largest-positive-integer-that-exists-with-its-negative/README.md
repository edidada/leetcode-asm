# 2441. Largest Positive Integer That Exists With Its Negative

[LeetCode](https://leetcode.com/problems/largest-positive-integer-that-exists-with-its-negative/)

## 思路

用两个布尔标记数组分别记录出现过的正整数及其绝对值对应的负整数。由于值域为 0..1000，从 1000 向下扫描，第一个同时出现在两个数组中的 `k` 就是答案；都不存在则返回 -1。

## 复杂度

- 时间：O(n + V)，V = 1001
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
