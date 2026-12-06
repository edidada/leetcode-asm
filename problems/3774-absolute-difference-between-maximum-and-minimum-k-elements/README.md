# 3774. Absolute Difference Between Maximum and Minimum K Elements

[LeetCode](https://leetcode.com/problems/absolute-difference-between-maximum-and-minimum-k-elements/)

## 思路

复制后升序排序，前 k 个之和是最小 k 元素之和，后 k 个之和是最大 k 元素之和，取绝对差。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
