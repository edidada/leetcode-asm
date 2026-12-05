# 1961. Check If String Is a Prefix of Array

[LeetCode](https://leetcode.com/problems/check-if-string-is-a-prefix-of-array/)

## 思路

按顺序遍历 `words`，逐字符与 `s` 比较。如果 `s` 在某个单词结束时恰好读完，则返回真；如果 `s` 在某个单词中间读完，或者在所有单词用完后仍未读完，则返回假。不能只判断 `s` 是否为整个拼接结果的前缀，必须恰好在单词边界结束。

## 复杂度

- 时间：O(L)，L 为所有单词的总长度
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
