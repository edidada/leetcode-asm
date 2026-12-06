# 2229. Check if an Array Is Consecutive

[LeetCode](https://leetcode.com/problems/check-if-an-array-is-consecutive/)

## 思路

把数组复制一份并堆排序，然后检查每个相邻元素是否恰好相差 1。这样同时
保证了最大值减最小值等于 `n-1` 且所有元素互不相同。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)（静态缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
