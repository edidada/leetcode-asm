# 1685. Sum of Absolute Differences in a Sorted Array

[LeetCode](https://leetcode.com/problems/sum-of-absolute-differences-in-a-sorted-array/)

## 思路

数组已经有序，因此对下标 `i`，左侧元素都不大于 `nums[i]`，右侧元素都
不小于 `nums[i]`。利用前缀和与总和，把绝对值和拆成：

- 左侧：`nums[i] * i - prefix`
- 右侧：`(total - prefix - nums[i]) - nums[i] * (n - 1 - i)`

两项相加即为答案。

## 复杂度

- 时间：O(n)
- 空间：O(n)（结果数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
