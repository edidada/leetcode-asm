# 3159. Find Occurrences of an Element in an Array

[LeetCode](https://leetcode.com/problems/find-occurrences-of-an-element-in-an-array/)

## 思路

第一次遍历 `nums`，按顺序记录所有等于 `x` 的元素下标。之后对每个查询 `q`，
若 `q` 小于等于出现次数，答案为第 q 次出现的下标，否则返回 -1。

## 复杂度

- 时间：O(n + q)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
