# 11. Container With Most Water

[LeetCode](https://leetcode.com/problems/container-with-most-water/)

## 思路

双指针从两端向中间收缩，每次移动较短的一侧，过程中维护最大面积。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
