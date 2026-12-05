# 1925. Count Square Sum Triples

[LeetCode](https://leetcode.com/problems/count-square-sum-triples/)

## 思路

先把 `1..n` 中每个数的平方映射到该数本身，存进静态平方表。然后枚举所有 `a`、`b`，计算 `a^2 + b^2`，若不超过 `n^2` 且查表得到非零的 `c`，说明存在一组有序三元组 `(a, b, c)`，答案加一。

## 复杂度

- 时间：O(n^2)
- 空间：O(n^2)（固定大小的平方表）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
