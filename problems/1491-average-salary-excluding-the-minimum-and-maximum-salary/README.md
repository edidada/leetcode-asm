# 1491. Average Salary Excluding the Minimum and Maximum Salary

[LeetCode](https://leetcode.com/problems/average-salary-excluding-the-minimum-and-maximum-salary/)

## 思路

一趟扫描求和并维护最大值、最小值，最后 `(sum - max - min) / (n - 2)`，用 SSE2 做整数到双精度转换。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
