# 704. Binary Search

[LeetCode](https://leetcode.com/problems/binary-search/)

## 思路

维护闭区间 [lo, hi]，每次取中点比较并缩小范围。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
