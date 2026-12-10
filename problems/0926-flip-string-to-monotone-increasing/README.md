# 926. Flip String to Monotone Increasing

[LeetCode](https://leetcode.com/problems/flip-string-to-monotone-increasing/)

## 思路

从左往右扫描，维护 `ones`（已见 1 的个数）与 `flips`（把已见 0 全翻成 1 的花费）。每读一个字符后令 `flips = min(flips, ones)`，含义是“从这里开始把后面全部当 1”，最终 flips 即答案。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
