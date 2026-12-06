# 2070. Most Beautiful Item for Each Query

[LeetCode](https://leetcode.com/problems/most-beautiful-item-for-each-query/)

## 思路

把物品按价格升序排序，并预处理前缀最大 beauty，表示不高于当前价格的最美物品。对每个查询二分找到最后一个价格不超过 query 的位置，取对应前缀最大值；没有满足价格的物品时答案为 0。

## 复杂度

- 时间：O((n + q) log n)
- 空间：O(n + q)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
