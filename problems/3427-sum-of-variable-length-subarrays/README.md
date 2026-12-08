# 3427. Sum of Variable Length Subarrays

[LeetCode](https://leetcode.com/problems/sum-of-variable-length-subarrays/)

## 思路

小标 `i` 的元素会被包含在 `(i + 1) * (n - i)` 个连续子数组中，直接把每个元素乘上出现次数求和即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
