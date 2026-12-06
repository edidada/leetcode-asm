# 1802. Maximum Value at a Given Index in a Bounded Array

[LeetCode](https://leetcode.com/problems/maximum-value-at-a-given-index-in-a-bounded-array/)

## 思路

二分答案 `v`。固定 `nums[index] = v` 时，为了让总和最小，左侧应从 `v-1` 开始逐个递减，递减到 1 后剩余位置全部取 1；右侧同理。用等差数列公式计算两侧最小和，若 `左 + v + 右 <= maxSum` 则 `v` 可行，否则缩小上界。

## 复杂度

- 时间：O(log maxSum)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
