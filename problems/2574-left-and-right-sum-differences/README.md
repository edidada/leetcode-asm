# 2574. Left and Right Sum Differences

[LeetCode](https://leetcode.com/problems/left-and-right-sum-differences/)

## 思路

先求出整个数组的总和，然后从左到右遍历。遍历时维护左侧元素和 `left`，当前元素的右侧和等于 `total - left - nums[i]`，答案即为 `|left - right|`。

## 复杂度

- 时间：O(n)
- 空间：O(n)（静态结果数组）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
