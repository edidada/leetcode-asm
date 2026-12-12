# 132. Palindrome Partitioning II

[LeetCode](https://leetcode.com/problems/palindrome-partitioning-ii/)

## 思路

O(n²) 预处理回文子串表，再一维 DP 求最少切割数。

## 复杂度

- 时间 O(n²)，空间 O(n²)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
