# 2279. Maximum Bags With Full Capacity of Rocks

[LeetCode](https://leetcode.com/problems/maximum-bags-with-full-capacity-of-rocks/)

## 思路

第 `i` 个袋子还缺 `capacity[i] - rocks[i]` 块石头才能装满。

把所有缺口从小到大排序，然后依次用 `additionalRocks` 去补。因为缺口越小越容易补满，贪心地优先补小缺口可以得到最多的满袋数。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
