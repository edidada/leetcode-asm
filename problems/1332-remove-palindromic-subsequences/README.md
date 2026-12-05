# 1332. Remove Palindromic Subsequences

[LeetCode](https://leetcode.com/problems/remove-palindromic-subsequences/)

## 思路

字符串只包含 `'a'` 和 `'b'`：

- 空串需要 0 步；
- 若原串本身就是回文串，删除整个串即可，需要 1 步；
- 否则，先删除所有 `'a'`（它们构成回文子序列），再删除所有 `'b'`，共 2 步。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
