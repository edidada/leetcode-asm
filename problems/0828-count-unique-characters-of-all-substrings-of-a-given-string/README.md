# 828. Count Unique Characters of All Substrings of a Given String

[LeetCode](https://leetcode.com/problems/count-unique-characters-of-all-substrings-of-a-given-string/)

## 思路

换个角度：统计每个位置 `i` 的字符在多少个子串里是「该字符的唯一一次出现」。设 `prev[i]`、`next[i]` 为左右最近的同字符位置，则该数量为 `(i - prev[i]) * (next[i] - i)`，全部相加即可。左侧用一次正序扫描得到 `prev`，右侧用一次逆序扫描维护 26 个字母的最近位置。

## 复杂度

- 时间 O(n)，空间 O(n)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
