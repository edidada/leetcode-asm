# 3582. Generate Tag for Video Caption

[LeetCode](https://leetcode.com/problems/generate-tag-for-video-caption/)

## 思路

按空格切词，首词全小写、其余词仅首字母大写，拼接后加 #，并截断到 100 个字符。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
