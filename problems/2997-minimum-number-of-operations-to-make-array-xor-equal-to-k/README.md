# 2997. Minimum Number of Operations to Make Array XOR Equal to K

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-make-array-xor-equal-to-k/)

## 思路

一次操作可以翻转数组中某个数的任意一个二进制位。所有元素异或得到 `x`，要变成 `k` 只需翻转 `x ^ k` 中为 1 的位，因此答案就是 `x ^ k` 的 popcount。

## 复杂度

- 时间：O(n + log V)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
