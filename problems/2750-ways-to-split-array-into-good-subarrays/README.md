# 2750. Ways to Split Array Into Good Subarrays

[LeetCode](https://leetcode.com/problems/ways-to-split-array-into-good-subarrays/)

## 思路

好子数组必须恰好含有一个 1。设相邻两个 1 之间有 `z` 个 0，那么切分点可以放在这 `z + 1` 个空隙中的任意一个。把所有相邻 1 的选择数相乘，并对 `1e9+7` 取模。若数组中没有 1，答案为 0。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
