# 376. Wiggle Subsequence

[LeetCode](https://leetcode.com/problems/wiggle-subsequence/)

## 思路

贪心：维护以「上摆结尾」的最长长度 `up` 和以「下摆结尾」的 `down`，遇到上升就 `up=down+1`，遇到下降就 `down=up+1`，相等则跳过。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
