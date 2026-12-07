# 209. Minimum Size Subarray Sum

[LeetCode](https://leetcode.com/problems/minimum-size-subarray-sum/)

## 思路

滑动窗口：右指针扩张累加，只要窗口和仍不小于 target 就不断收缩左指针并更新最短长度。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
