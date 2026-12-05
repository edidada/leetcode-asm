# 3498. Reverse Degree of a String

[LeetCode](https://leetcode.com/problems/reverse-degree-of-a-string/)

## 思路

遍历字符串，对下标 `i` 处的字符 `c`，其反向字母序号为 `26 - (c - 'a')`，乘以 `i + 1` 后累加。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
