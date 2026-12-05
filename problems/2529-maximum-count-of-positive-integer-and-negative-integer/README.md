# 2529. Maximum Count of Positive Integer and Negative Integer

[LeetCode](https://leetcode.com/problems/maximum-count-of-positive-integer-and-negative-integer/)

## 思路

一次遍历数组，分别统计大于 0 和小于 0 的元素个数，最后返回两者的较大值。0 不计入任何一方。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
