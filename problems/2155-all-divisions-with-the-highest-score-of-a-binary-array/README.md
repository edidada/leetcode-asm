# 2155. All Divisions With the Highest Score of a Binary Array

[LeetCode](https://leetcode.com/problems/all-divisions-with-the-highest-score-of-a-binary-array/)

## 思路

在下标 `i` 处划分时，分数等于 `nums[0..i-1]` 中 0 的个数加上 `nums[i..n-1]` 中 1 的个数。先统计整个数组 1 的总数，再从左到右维护左侧 0 和左侧 1 的个数，即可 O(1) 算出每个划分点的分数。第一遍求最大分数，第二遍收集所有达到最大分数的下标。

## 复杂度

- 时间：O(n)
- 空间：O(n)（结果数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
