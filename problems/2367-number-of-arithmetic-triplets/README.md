# 2367. Number of Arithmetic Triplets

[LeetCode](https://leetcode.com/problems/number-of-arithmetic-triplets/)

## 思路

三重循环枚举所有下标组合 `i < j < k`，检查 `nums[j] - nums[i] == diff` 且 `nums[k] - nums[j] == diff`，满足就计数。数组严格递增，可以提前跳过不满足第一段差值的情况。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
