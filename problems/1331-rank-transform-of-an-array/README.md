# 1331. Rank Transform of an Array

[LeetCode](https://leetcode.com/problems/rank-transform-of-an-array/)

## 思路

复制数组排序去重得到有序唯一序列，再对每个原值二分查找其 1-based 名次。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
