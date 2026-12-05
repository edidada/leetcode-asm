# 1160. Find Words That Can Be Formed by Characters

[LeetCode](https://leetcode.com/problems/find-words-that-can-be-formed-by-characters/)

## 思路

先统计 `chars` 中 26 个字母的出现次数。对每个单词单独统计字母频次，若所有字母的频次都不超过 `chars` 中的频次，则该单词可以由 `chars` 组成，把长度累加到答案。

## 复杂度

- 时间：O(C + 总字符数)
- 空间：O(1)（两个 26 字节计数数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
