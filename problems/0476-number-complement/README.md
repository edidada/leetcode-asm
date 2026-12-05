# 476. Number Complement

[LeetCode](https://leetcode.com/problems/number-complement/)

## 思路

用 BSR 找到最高有效位，构造同位数全 1 掩码后异或。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
