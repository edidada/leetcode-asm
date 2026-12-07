# 2653. Sliding Subarray Beauty

[LeetCode](https://leetcode.com/problems/sliding-subarray-beauty/)

## 思路

值域为 `[-50, 50]`，用长度为 101 的计数数组维护滑动窗口。每个窗口线性扫描计数数组，找到第 `x` 小的值；若为负数则作为 beauty，否则为 0。移动窗口时更新两个端点的计数。

## 复杂度

- 时间：O(n * 101)
- 空间：O(n)（结果数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
