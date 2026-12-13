# 693. Binary Number with Alternating Bits

[LeetCode](https://leetcode.com/problems/binary-number-with-alternating-bits/)

## 思路

交替位意味着 `n ^ (n >> 1)` 的二进制全为 1；判断 `x & (x + 1) == 0` 即可。

## 复杂度

- 时间 O(1)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
