# 290. Word Pattern

[LeetCode](https://leetcode.com/problems/word-pattern/)

## 思路

按空格切分单词，维护 pattern 字符到单词序号的映射与单词到字符的反向映射，双向都必须一致。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
