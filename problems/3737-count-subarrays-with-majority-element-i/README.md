# 3737. Count Subarrays With Majority Element I

[LeetCode](https://leetcode.com/problems/count-subarrays-with-majority-element-i/)

## 思路

`n <= 1000`，枚举所有子数组并统计 `target` 出现次数，满足 `2 * count > 长度` 就计数。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
