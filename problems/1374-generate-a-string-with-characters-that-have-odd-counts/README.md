# 1374. Generate a String With Characters That Have Odd Counts

[LeetCode](https://leetcode.com/problems/generate-a-string-with-characters-that-have-odd-counts/)

## 思路

每个字符出现的次数都必须是奇数。先放 `n-1` 个 `'a'`：若 `n` 是偶数，再补一个 `'b'`；若 `n` 是奇数，再补一个 `'a'`。这样所有字符计数都为奇数。

## 复杂度

- 时间：O(n)
- 空间：O(n)（返回字符串）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
