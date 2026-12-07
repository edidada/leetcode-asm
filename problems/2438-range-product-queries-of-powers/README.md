# 2438. Range Product Queries of Powers

[LeetCode](https://leetcode.com/problems/range-product-queries-of-powers/)

## 思路

先把 `n` 的二进制中所有为 1 的位拆成对应的 2 的幂，得到有序的幂数组。对每个查询区间 `[l, r]` 顺序累乘这些幂，并在每一步对 `1e9+7` 取模。

## 复杂度

- 时间：O(log n + q · log n)
- 空间：O(q)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
