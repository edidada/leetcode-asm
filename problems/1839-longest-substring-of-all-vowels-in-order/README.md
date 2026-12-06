# 1839. Longest Substring Of All Vowels in Order

[LeetCode](https://leetcode.com/problems/longest-substring-of-all-vowels-in-order/)

## 思路

把字符串划分成字符非递减的连续组。合法的漂亮子串必须以 `a` 开头、字符非递减、并且最后一个字符是 `u`（这意味着 `a,e,i,o,u` 全部按顺序出现）。扫描每个以 `a` 开头的组，检查组尾是否为 `u`，更新最大长度。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
