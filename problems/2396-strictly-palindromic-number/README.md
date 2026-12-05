# 2396. Strictly Palindromic Number

[LeetCode](https://leetcode.com/problems/strictly-palindromic-number/)

## 思路

不存在严格回文数。对任意 `n >= 5`，在 `n - 2` 进制下 `n` 表示为 `"12"`，不是回文；`n = 4` 在 2 进制下是 `"100"`，也不是回文。因此恒返回 `false`。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
