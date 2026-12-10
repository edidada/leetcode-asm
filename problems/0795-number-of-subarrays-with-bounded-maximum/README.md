# 795. Number of Subarrays with Bounded Maximum

[LeetCode](https://leetcode.com/problems/number-of-subarrays-with-bounded-maximum/)

## 思路

枚举左端点并向右扫描，维护区间最大值。最大值落在 `[left, right]` 就计数；超过 `right` 时后面的区间都不合法，可以直接跳出。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
