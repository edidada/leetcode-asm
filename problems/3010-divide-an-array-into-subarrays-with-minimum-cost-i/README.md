# 3010. Divide an Array Into Subarrays With Minimum Cost I

[LeetCode](https://leetcode.com/problems/divide-an-array-into-subarrays-with-minimum-cost-i/)

## 思路

分成三个子数组时，第一段起点固定是 `nums[0]`，另外两段的起点可以在剩余元素中任选。因此答案为 `nums[0]` 加上剩余元素中最小的两个值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
