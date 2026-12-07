# 3158. Find the XOR of Numbers Which Appear Twice

[LeetCode](https://leetcode.com/problems/find-the-xor-of-numbers-which-appear-twice/)

## 思路

用一个计数数组统计每个值出现的次数，然后扫描所有可能的值，把出现次数恰好为 2 的值异或起来。

## 复杂度

- 时间：O(n + 值域)
- 空间：O(值域)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
