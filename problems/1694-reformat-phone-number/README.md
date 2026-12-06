# 1694. Reformat Phone Number

[LeetCode](https://leetcode.com/problems/reformat-phone-number/)

## 思路

先过滤掉空格和连字符，只保留数字。然后每次输出 3 位数字并加 `-`；当剩余数字不超过 4 位时，若为 4 位则拆成 `2+2`，否则直接输出剩余的 2 或 3 位。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
