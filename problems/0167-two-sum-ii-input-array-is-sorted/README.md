# 167. Two Sum II - Input Array Is Sorted

[LeetCode](https://leetcode.com/problems/two-sum-ii-input-array-is-sorted/)

## 思路

有序数组双指针：和偏小左移，偏大右移；返回 1-based 下标。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
