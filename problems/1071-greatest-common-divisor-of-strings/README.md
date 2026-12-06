# 1071. Greatest Common Divisor of Strings

[LeetCode](https://leetcode.com/problems/greatest-common-divisor-of-strings/)

## 思路

若 str1+str2 与 str2+str1 不相等则无解；否则答案是 str1 长度为两串长度 gcd 的前缀。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
