# 1295. Find Numbers with Even Number of Digits

[LeetCode](https://leetcode.com/problems/find-numbers-with-even-number-of-digits/)

## 思路

逐个数字做除以 10 的循环来统计十进制位数，若位数为偶数则计数加一。

## 复杂度

- 时间：O(n * log V)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
