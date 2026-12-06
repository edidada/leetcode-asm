# 1775. Equal Sum Arrays With Minimum Number of Operations

[LeetCode](https://leetcode.com/problems/equal-sum-arrays-with-minimum-number-of-operations/)

## 思路

设两数组和的差为 `delta`（取绝对值），并让和较大的数组在前。一次操作在较大和数组中
最多减少 `x - 1`，在较小和数组中最多增加 `6 - x`，两者都落在 `1..5`。
统计每个增益值的可用次数，从 5 开始贪心使用，直到差值被消除；若用尽仍无法消除则返回 `-1`。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
