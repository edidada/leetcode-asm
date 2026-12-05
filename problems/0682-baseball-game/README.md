# 682. Baseball Game

[LeetCode](https://leetcode.com/problems/baseball-game/)

## 思路

用数组模拟栈，同时维护总分，依次处理数字、+、D、C。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
