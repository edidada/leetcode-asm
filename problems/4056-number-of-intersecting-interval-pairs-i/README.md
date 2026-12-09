# 4056. Number of Intersecting Interval Pairs I

[LeetCode](https://leetcode.com/problems/number-of-intersecting-interval-pairs-i/)

## 思路

闭区间 `[s1,e1]` 与 `[s2,e2]` 相交的充要条件是 `s1 <= e2 且 s2 <= e1`，直接枚举所有点对统计。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
