# 1695. Maximum Erasure Value

[LeetCode](https://leetcode.com/problems/maximum-erasure-value/)

## 思路

要求删除一个所有元素互不相同的子数组，并使其和最大。用滑动窗口维护一个
无重复元素的区间，同时记录区间和。右端扩张时，通过 `last` 数组判断新元素
上次出现的位置是否仍在窗口内；若是，则移动左端直到窗口重新无重复。

## 复杂度

- 时间：O(n)
- 空间：O(max(nums))

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
