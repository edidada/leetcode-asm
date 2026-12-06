# 1638. Count Substrings That Differ by One Character

[LeetCode](https://leetcode.com/problems/count-substrings-that-differ-by-one-character/)

## 思路

枚举 `s` 和 `t` 的起始下标 `i`、`j`，然后从这两个位置同时向右扩展。扩展过程中统计当前两个子串不同字符的个数：

- 不同字符数为 1 时，答案加一；
- 不同字符数超过 1 时停止扩展。

每个起始点最多扩展 `min(n, m)` 次，整体复杂度为 O(n·m·min(n,m))。

## 复杂度

- 时间：O(n·m·min(n,m))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
