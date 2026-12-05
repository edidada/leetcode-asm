# 2185. Counting Words With a Given Prefix

[LeetCode](https://leetcode.com/problems/counting-words-with-a-given-prefix/)

## 思路

遍历每个单词，与 `pref` 逐字符比较。若 `pref` 先到达结尾，则说明该单词以 `pref` 为前缀。

## 复杂度

- 时间：O(总字符数)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
