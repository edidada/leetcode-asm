# 3029. Minimum Time to Revert Word to Initial State I

[LeetCode](https://leetcode.com/problems/minimum-time-to-revert-word-to-initial-state-i/)

## 思路

第 `t` 秒后，原字符串剩下后缀 `word[t*k..]`。只要这段后缀与 `word` 的同长度前缀相同，就可以通过追加合适的字符复原。若 `t*k >= n`，则原字符已全部被移除，一定可以复原。

## 复杂度

- 时间：O(n^2 / k)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
