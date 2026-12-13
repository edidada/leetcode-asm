# 600. Non-negative Integers without Consecutive Ones

[LeetCode](https://leetcode.com/problems/non-negative-integers-without-consecutive-ones/)

## 思路

`f[i]` 表示 i 位（含前导零）二进制串中不含连续 1 的数量，满足 `f[0]=1, f[1]=2, f[i]=f[i-1]+f[i-2]`。从高位向低位扫描 n 的二进制：遇到 1 时，这一位取 0 的低位可任意（`f[i]` 种）全部计入；若上一位也是 1，则后续都被 n 的前缀限制，直接返回；否则继续。扫完再加上 n 本身。

## 复杂度

- 时间：O(log n)
- 空间：O(log n) 静态数组

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
