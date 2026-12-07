# 2541. Minimum Operations to Make Array Equal II

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-array-equal-ii/)

## 思路

令 `diff[i] = nums1[i] - nums2[i]`。每次操作相当于给一个位置 `+k`、另一个位置 `-k`，所以：

- 每个 `diff[i]` 必须能被 `k` 整除；
- 所有 `diff` 之和必须为 0；
- 最少操作次数等于正 `diff` 之和除以 `k`。

`k == 0` 时无法做任何改变，两个数组必须完全相同。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
