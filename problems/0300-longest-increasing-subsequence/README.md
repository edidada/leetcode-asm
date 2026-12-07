# 300. Longest Increasing Subsequence

[LeetCode](https://leetcode.com/problems/longest-increasing-subsequence/)

## 思路

维护长度为 len 的 tails 数组（各长度最小结尾），对每个数二分定位后替换。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
