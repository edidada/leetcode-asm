# 405. Convert a Number to Hexadecimal

[LeetCode](https://leetcode.com/problems/convert-a-number-to-hexadecimal/)

## 思路

按 32 位无符号数处理，每次取低 4 位生成十六进制字符，最后反转。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
