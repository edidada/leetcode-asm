# 3810. Minimum Operations to Reach Target Array

[LeetCode](https://leetcode.com/problems/minimum-operations-to-reach-target-array/)

## 思路

一次操作只针对某个值 `x`，所以答案等于 `nums[i] != target[i]` 位置上 `nums[i]` 的不同取值个数；收集后排序并数不同块。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
