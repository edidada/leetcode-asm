# 3099. Harshad Number

[LeetCode](https://leetcode.com/problems/harshad-number/)

## 思路

先逐位取出 `x` 的十进制数字并求和。若 `x` 能被数字和整除（即 `x % sum == 0`），说明它是 Harshad 数，返回该数字和；否则返回 `-1`。

## 复杂度

- 时间：O(log x)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
