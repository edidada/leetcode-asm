# 2520. Count the Digits That Divide a Number

[LeetCode](https://leetcode.com/problems/count-the-digits-that-divide-a-number/)

## 思路

逐位分解 `num`，对每一位非零数字判断 `num % digit == 0`，满足则计数加一。数字 0 直接跳过，避免除零。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
