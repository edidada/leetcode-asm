# 611. Valid Triangle Number

[LeetCode](https://leetcode.com/problems/valid-triangle-number/)

## 思路

先升序排序。固定最长边 `c = nums[k]`，用双指针 i、j 在 `[0, k)` 内统计：若 `nums[i] + nums[j] > nums[k]`，则 j 左侧的所有 i 都满足，直接累加 `j - i` 并右移 j，否则右移 i。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。