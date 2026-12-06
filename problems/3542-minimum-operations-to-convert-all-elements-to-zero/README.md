# 3542. Minimum Operations to Convert All Elements to Zero

[LeetCode](https://leetcode.com/problems/minimum-operations-to-convert-all-elements-to-zero/)

## 思路

统计“比前一个元素严格更大”的次数（首个元素与 0 比较），每次这样的上升恰好多需要一次操作。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
