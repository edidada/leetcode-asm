# 1456. Maximum Number of Vowels in a Substring of Given Length

[LeetCode](https://leetcode.com/problems/maximum-number-of-vowels-in-a-substring-of-given-length/)

## 思路

先统计前 k 个字符中的元音数，然后滑动窗口：每步移出一个字符、移入一个字符，
同步更新当前元音数并记录最大值。元音判断用小整数位掩码完成。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
