# 910. Smallest Range II

[LeetCode](https://leetcode.com/problems/smallest-range-ii/)

## 思路

排序后必然存在一个分界点：前一段都加 k、后一段都减 k。枚举分界点 i，极差为 `max(nums[n-1]-k, nums[i]+k) - min(nums[0]+k, nums[i+1]-k)`，取所有方案最小值。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
