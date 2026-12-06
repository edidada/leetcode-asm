# 219. Contains Duplicate II

[LeetCode](https://leetcode.com/problems/contains-duplicate-ii/)

## 思路

哈希表记录每个值最近一次出现的下标，命中时判断下标差是否不超过 k。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
