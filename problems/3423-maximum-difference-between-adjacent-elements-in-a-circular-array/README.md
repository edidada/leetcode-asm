# 3423. Maximum Difference Between Adjacent Elements in a Circular Array

[LeetCode](https://leetcode.com/problems/maximum-difference-between-adjacent-elements-in-a-circular-array/)

## 思路

对每个下标 i，计算它与下一个元素（最后一个元素的下一个是第一个）
的差的绝对值，取其中的最大值。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
