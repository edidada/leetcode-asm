# 3084. Count Substrings Starting and Ending with Given Character

[LeetCode](https://leetcode.com/problems/count-substrings-starting-and-ending-with-given-character/)

## 思路

子串的起点和终点都必须是字符 `c`。若 `c` 一共出现 `k` 次，任选两个位置（可以相同）作为起点和终点，因此答案为 `k * (k + 1) / 2`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
