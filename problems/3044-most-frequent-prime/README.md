# 3044. Most Frequent Prime

[LeetCode](https://leetcode.com/problems/most-frequent-prime/)

## 思路

从矩阵的每个格子出发，沿 8 个方向之一不断拼接数字。每次拼接后判断是否大于 10 且为素数，用计数数组统计频次。最后返回频次最高的素数，频次相同时取较大值；没有素数则返回 -1。

## 复杂度

- 时间：O(m n * 8 * max(m,n) * sqrt(V))
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
