# 3557. Find Maximum Number of Non-Intersecting Substrings

[LeetCode](https://leetcode.com/problems/find-maximum-number-of-non-intersecting-substrings/)

## 思路

从左到右扫描字符串，维护每个字母最近一次出现的位置。遇到长度至少为 4、首尾字母相同的子串时立即选取它：结束得越早，留给后面的空间越大。选取后清空所有记录，使后续子串与已选子串互不相交。

## 复杂度

- 时间：O(n)
- 空间：O(1)（26 个字母的位置表）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
