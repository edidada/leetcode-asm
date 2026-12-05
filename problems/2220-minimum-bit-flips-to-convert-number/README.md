# 2220. Minimum Bit Flips to Convert Number

[LeetCode](https://leetcode.com/problems/minimum-bit-flips-to-convert-number/)

## 思路

对 `start` 和 `goal` 做异或，结果中为 1 的位就是两者不同的位，统计这些 1 的个数即可。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
