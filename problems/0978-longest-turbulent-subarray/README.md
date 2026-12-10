# 978. Longest Turbulent Subarray

[LeetCode](https://leetcode.com/problems/longest-turbulent-subarray/)

## 思路

滑动窗口：记录上一对相邻元素的比较符号，若当前符号与上一位相反则湍流段长度加一，否则重置为 2（相等则重置为 1），全程维护最大值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
