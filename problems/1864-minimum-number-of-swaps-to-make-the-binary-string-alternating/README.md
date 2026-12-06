# 1864. Minimum Number of Swaps to Make the Binary String Alternating

[LeetCode](https://leetcode.com/problems/minimum-number-of-swaps-to-make-the-binary-string-alternating/)

## 思路

统计字符串中 `0` 和 `1` 的数量。如果两者之差超过 1，则无论怎么交换都不可能交替，
返回 `-1`。

分别考虑以 `0` 开头和以 `1` 开头的交替模式，统计当前字符串与目标模式的错位数。
一次交换可以修正两个错位，因此交换次数是错位数的一半。若 `0`、`1` 数量相等，
两种模式都可行，取较小值；否则只能选择数量较多字符开头的模式。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
