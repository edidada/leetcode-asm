# 357. Count Numbers with Unique Digits

[LeetCode](https://leetcode.com/problems/count-numbers-with-unique-digits/)

## 思路

按位数累加：0 位数只有 1 个；i 位数（`1<=i<=10`）的个数为 `9*9*8*...`，即首位的 9 种选择乘以逐位递减的选择数；超过 10 位必然重复，不再增加。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
