# 2273. Find Resultant Array After Removing Anagrams

[LeetCode](https://leetcode.com/problems/find-resultant-array-after-removing-anagrams/)

## 思路

从左到右扫描单词，为每个单词计算 26 个字母的计数签名。用上一个保留下来的单词
的签名做比较：如果当前单词与它互为异位词，就删除当前单词；否则保留当前单词并
更新签名。返回静态指针数组。

## 复杂度

- 时间：O(n * L)
- 空间：O(n + 26)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
