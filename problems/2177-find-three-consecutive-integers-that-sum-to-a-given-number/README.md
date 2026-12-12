# 2177. Find Three Consecutive Integers That Sum to a Given Number

[LeetCode](https://leetcode.com/problems/find-three-consecutive-integers-that-sum-to-a-given-number/)

## 思路

三个连续整数之和等于中间数的 3 倍：`num % 3 == 0` 时解为 `[q-1, q, q+1]`，否则无解返回长度为 0。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
