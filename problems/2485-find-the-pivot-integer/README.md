# 2485. Find the Pivot Integer

[LeetCode](https://leetcode.com/problems/find-the-pivot-integer/)

## 思路

要求 `1 + 2 + ... + x = x + (x+1) + ... + n`。两边都包含 `x`，等价于 `x² = n(n+1)/2`。先计算总和，再从小到大枚举 `x`，若 `x²` 等于总和则返回 `x`；超过总和或枚举结束仍无解则返回 -1。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
