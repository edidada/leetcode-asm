# 3904. Smallest Stable Index II

[LeetCode](https://leetcode.com/problems/smallest-stable-index-ii/)

## 思路

与 I 完全相同的一遍预处理 + 一遍扫描：后缀最小值数组 + 前缀最大值，逐点比较不稳定度与 `k`，返回首个稳定下标。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
