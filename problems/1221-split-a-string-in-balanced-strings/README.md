# 1221. Split a String in Balanced Strings

[LeetCode](https://leetcode.com/problems/split-a-string-in-balanced-strings/)

## 思路

贪心扫描：遇到 `L` 让 `balance` 加 1，遇到 `R` 让 `balance` 减 1。每当 `balance` 回到 0，就说明当前片段中 `L` 和 `R` 数量相等，可以切分，答案加 1。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
