# 459. Repeated Substring Pattern

[LeetCode](https://leetcode.com/problems/repeated-substring-pattern/)

## 思路

枚举所有能整除长度 n 的子串长度 d，逐字符比较 s[i] 与 s[i-d]（d 为周期本身），无需额外空间。

## 复杂度

- 时间 O(n^2) 最坏，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
