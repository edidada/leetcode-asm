# 2134. Minimum Swaps to Group All 1's Together II

[LeetCode](https://leetcode.com/problems/minimum-swaps-to-group-all-1s-together-ii/)

## 思路

设数组中 1 的总数为 `k`。最终所有 1 会占据长度为 `k` 的连续区间。由于数组是环形的，用长度为 `k` 的滑动窗口枚举所有可能的连续区间，窗口内 0 的个数就是需要交换的次数，取最小值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
