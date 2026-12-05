# 2283. Check if Number Has Equal Digit Count and Digit Value

[LeetCode](https://leetcode.com/problems/check-if-number-has-equal-digit-count-and-digit-value/)

## 思路

先统计字符串中 0-9 每个数字出现的次数，然后逐位检查：下标 `i` 对应的数字值应等于数字 `i` 在串中出现的次数。

## 复杂度

- 时间：O(n)
- 空间：O(1)（10 个计数器）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
