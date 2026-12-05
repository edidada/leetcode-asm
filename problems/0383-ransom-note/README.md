# 383. Ransom Note

[LeetCode](https://leetcode.com/problems/ransom-note/)

## 思路

先统计 magazine 中每个字母的数量，再逐个消耗 ransomNote 的字符。

## 复杂度

- 时间：O(n+m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
