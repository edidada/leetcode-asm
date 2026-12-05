# 1869. Longer Contiguous Segments of Ones than Zeros

[LeetCode](https://leetcode.com/problems/longer-contiguous-segments-of-ones-than-zeros/)

## 思路

一次扫描同时维护当前连续 1 的长度、当前连续 0 的长度，以及两者的历史最大值。
遇到 `1` 时清零连续 0 计数，遇到 `0` 时清零连续 1 计数，最后比较两个最大长度。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
