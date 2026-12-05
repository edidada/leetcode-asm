# 3105. Longest Strictly Increasing or Strictly Decreasing Subarray

[LeetCode](https://leetcode.com/problems/longest-strictly-increasing-or-strictly-decreasing-subarray/)

## 思路

遍历数组并同时维护两个长度：当前严格递增连续段的长度 `inc` 和严格递减连续段的长度 `dec`。相邻元素增大时 `inc++` 且 `dec` 重置为 1；减小时反之；相等时两者都重置为 1。过程中取最大值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
