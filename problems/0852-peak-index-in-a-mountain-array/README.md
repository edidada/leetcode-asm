# 852. Peak Index in a Mountain Array

[LeetCode](https://leetcode.com/problems/peak-index-in-a-mountain-array/)

## 思路

标准二分：比较 `arr[mid]` 与 `arr[mid+1]`，若上升则峰在右半区，否则在左半区（含 mid），最终 `lo == hi` 即峰下标。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
