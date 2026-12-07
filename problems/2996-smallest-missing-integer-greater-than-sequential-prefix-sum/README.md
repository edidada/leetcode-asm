# 2996. Smallest Missing Integer Greater Than Sequential Prefix Sum

[LeetCode](https://leetcode.com/problems/smallest-missing-integer-greater-than-sequential-prefix-sum/)

## 思路

先求最长的连续递增前缀（满足 `nums[i] == nums[i-1] + 1`）的元素和。然后用布尔集合标记数组中出现过的值，从该和开始向上寻找第一个没有出现过的整数。

## 复杂度

- 时间：O(n + 值域)
- 空间：O(值域)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
