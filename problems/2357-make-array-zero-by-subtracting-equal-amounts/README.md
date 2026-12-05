# 2357. Make Array Zero by Subtracting Equal Amounts

[LeetCode](https://leetcode.com/problems/make-array-zero-by-subtracting-equal-amounts/)

## 思路

每次选一个正数 `x` 并把所有正数减去 `x`。排序后依次消除不同的正数即可，因此最少操作次数等于数组中不同正数的个数。用 101 字节的标记数组去重计数。

## 复杂度

- 时间：O(n + V)，V 为值域大小（101）
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
