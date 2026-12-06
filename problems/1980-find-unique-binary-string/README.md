# 1980. Find Unique Binary String

[LeetCode](https://leetcode.com/problems/find-unique-binary-string/)

## 思路

构造答案的第 i 位为 `nums[i][i]` 的反码。这样答案与第 i 个字符串在第 i 位上不同，因此与所有给定字符串都不同，必然是一个缺失的二进制串。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
