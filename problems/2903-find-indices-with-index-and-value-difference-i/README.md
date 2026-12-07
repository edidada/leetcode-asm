# 2903. Find Indices With Index and Value Difference I

[LeetCode](https://leetcode.com/problems/find-indices-with-index-and-value-difference-i/)

## 思路

暴力枚举所有下标对 `i` 和 `j >= i + indexDifference`，检查 `|nums[i] - nums[j]| >= valueDifference`。找到第一组就返回；否则返回 `[-1, -1]`。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
