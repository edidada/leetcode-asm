# 2769. Find the Maximum Achievable Number

[LeetCode](https://leetcode.com/problems/find-the-maximum-achievable-number/)

## 思路

每次操作可以同时把 `x` 增大 1、把 `num` 减小 1，差距每次缩小 2。操作 t 次后 `x` 最多比初始 `num` 大 `2t`，所以答案为 `num + 2t`。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
