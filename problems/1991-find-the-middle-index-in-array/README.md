# 1991. Find the Middle Index in Array

[LeetCode](https://leetcode.com/problems/find-the-middle-index-in-array/)

## 思路

先求出整个数组的和。然后从左往右扫描，维护 `left`，
则右侧和为 `total - left - nums[i]`。当二者相等时返回当前下标，
扫描结束仍无解则返回 -1。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
