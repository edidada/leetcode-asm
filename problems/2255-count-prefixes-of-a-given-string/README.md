# 2255. Count Prefixes of a Given String

[LeetCode](https://leetcode.com/problems/count-prefixes-of-a-given-string/)

## 思路

遍历每个单词，与 `s` 从前往后逐字符比较。如果单词先到达结尾，说明该单词是 `s` 的前缀。

## 复杂度

- 时间：O(总字符数)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
