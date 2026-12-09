# 3871. Count Commas in Range II

[LeetCode](https://leetcode.com/problems/count-commas-in-range-ii/)

## 思路

沿用分层公式：第 k 层（阈值 10^(3k)）贡献 `n - 10^(3k) + 1`，全部使用 64 位寄存器并在 10^18 处停止以避免乘法溢出。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
