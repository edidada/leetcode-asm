# 1855. Maximum Distance Between a Pair of Values

[LeetCode](https://leetcode.com/problems/maximum-distance-between-a-pair-of-values/)

## 思路

由于两个数组都是非递增的，可以用双指针。若 `nums1[i] <= nums2[j]`，则 `(i, j)` 合法，用 `j - i` 更新答案并右移 `j` 尝试更远的下标；否则 `nums1[i]` 太大，右移 `i`。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
