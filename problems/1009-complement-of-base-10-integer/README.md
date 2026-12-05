# 1009. Complement of Base 10 Integer

[LeetCode](https://leetcode.com/problems/complement-of-base-10-integer/)

## 思路

n = 0 时返回 1；否则构造与最高位等长的全 1 掩码后异或。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
