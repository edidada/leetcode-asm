# 2278. Percentage of Letter in String

[LeetCode](https://leetcode.com/problems/percentage-of-letter-in-string/)

## 思路

先统计目标字母出现的次数和字符串总长度，再计算 `count * 100 / len`，整数除法自动向下取整。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
