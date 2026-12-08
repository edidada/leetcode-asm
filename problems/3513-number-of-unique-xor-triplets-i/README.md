# 3513. Number of Unique XOR Triplets I

[LeetCode](https://leetcode.com/problems/number-of-unique-xor-triplets-i/)

## 思路

`nums` 是 `1..n` 的排列，且三元组下标允许重复。因此可用的异或结果只与 `n` 有关：

- `n <= 2`：答案为 `n`；
- `n >= 3`：所有异或结果恰好覆盖 `[0, 2^{bitlen(n)} - 1]`，答案为 `1 << bitlen(n)`。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
