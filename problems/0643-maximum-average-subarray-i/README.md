# 643. Maximum Average Subarray I

[LeetCode](https://leetcode.com/problems/maximum-average-subarray-i/)

## 思路

定长滑动窗口维护窗口和，取最大和再除以 k。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
