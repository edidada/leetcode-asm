# 374. Guess Number Higher or Lower

[LeetCode](https://leetcode.com/problems/guess-number-higher-or-lower/)

## 思路

二分区间 [1, n]；`guess(mid)` 返回 0 命中，负数说明猜大了，正数说明猜小了。mid 用 `lo + (hi - lo) / 2` 计算避免溢出。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。