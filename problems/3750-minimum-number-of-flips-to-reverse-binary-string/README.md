# 3750. Minimum Number of Flips to Reverse Binary String

[LeetCode](https://leetcode.com/problems/minimum-number-of-flips-to-reverse-binary-string/)

## 思路

把二进制位取出后，逐对比较首尾位，每一对不相同的位两侧都需要各翻转一次。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
