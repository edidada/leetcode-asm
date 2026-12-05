# 1624. Largest Substring Between Two Equal Characters

[LeetCode](https://leetcode.com/problems/largest-substring-between-two-equal-characters/)

## 思路

用一个长度 26 的数组记录每个小写字母第一次出现的下标（初始为 -1）。再次扫描字符串时，若当前字母已经出现过，则两位置之间子串长度为 `i - first[c] - 1`，用其更新最大值。没有重复字母时返回 -1。

## 复杂度

- 时间：O(n)
- 空间：O(1)（固定 26 个位置）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
