# 2224. Minimum Number of Operations to Convert Time

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-convert-time/)

## 思路

把两个时间都换算成分钟，差值用 60/15/5/1 贪心分解。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
