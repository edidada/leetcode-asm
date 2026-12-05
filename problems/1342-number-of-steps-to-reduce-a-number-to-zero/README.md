# 1342. Number of Steps to Reduce a Number to Zero

[LeetCode](https://leetcode.com/problems/number-of-steps-to-reduce-a-number-to-zero/)

## 思路

循环处理：偶数除以 2，奇数减 1，直到数字变为 0，同时统计步数。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
