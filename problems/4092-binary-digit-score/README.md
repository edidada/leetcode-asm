# 4092. Binary Digit Score

[LeetCode](https://leetcode.com/problems/binary-digit-score/)

## 思路

两次 `shr` 循环统计 `a`、`b` 的置位数 `s1`、`s2`；`s1 >= s2` 时返回乘积，否则返回整数除法 `s2 / s1`（`s1` 为 0 时返回 0）。

## 复杂度

- 时间：O(log a + log b)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
