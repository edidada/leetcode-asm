# 258. Add Digits

[LeetCode](https://leetcode.com/problems/add-digits/)

## 思路

数根公式：num == 0 ? 0 : 1 + (num - 1) % 9。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
