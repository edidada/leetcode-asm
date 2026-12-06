# 1673. Find the Most Competitive Subsequence

[LeetCode](https://leetcode.com/problems/find-the-most-competitive-subsequence/)

## 思路

用单调递增栈构造答案。遍历数组时，如果栈顶元素比当前元素大，并且弹出栈顶
后剩余元素仍足以凑满 `k` 个，就弹出栈顶。每个元素最多进出栈一次，最后取
栈中前 `k` 个元素即可。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
