# 3628. Maximum Number of Subsequences After One Inserting

[LeetCode](https://leetcode.com/problems/maximum-number-of-subsequences-after-one-inserting/)

## 思路

先统计原串中 `"LCT"` 子序列的数量 `base`，再计算插入一个字符能带来的最大增量：

- 插入 `'L'`：新增量等于插入位置之后 `"CT"` 子序列的个数，最大就是整个串的 `"CT"` 数；
- 插入 `'C'`：新增量等于左侧 `'L'` 数乘右侧 `'T'` 数，扫描所有位置取最大；
- 插入 `'T'`：新增量等于插入位置之前 `"LC"` 子序列的个数，最大就是整个串的 `"LC"` 数。

答案为 `base + max(三种增量)`，全程使用 64 位计数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
