# 2465. Number of Distinct Averages

[LeetCode](https://leetcode.com/problems/number-of-distinct-averages/)

## 思路

排序后每次取首尾两个数求和，用两两比较统计不同的和（和唯一决定平均数）。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
