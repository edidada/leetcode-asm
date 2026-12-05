# 1935. Maximum Number of Words You Can Type

[LeetCode](https://leetcode.com/problems/maximum-number-of-words-you-can-type/)

## 思路

先用一个 256 字节的布尔表记录所有坏键，再逐字符扫描 `text`。
遇到空格时结算当前单词：只要单词中没有出现坏键就计入答案。

## 复杂度

- 时间：O(n + m)，n 为 text 长度，m 为 brokenLetters 长度
- 空间：O(1)（固定 256 字节表）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
