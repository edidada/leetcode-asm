# 2815. Max Pair Sum in an Array

[LeetCode](https://leetcode.com/problems/max-pair-sum-in-an-array/)

## 思路

两个数能配对当且仅当它们的十进制表示中最大数字相同。枚举所有下标对 `i < j`，分别求最大数字，若相同则更新两数之和的最大值。若不存在配对返回 -1。

## 复杂度

- 时间：O(n² log V)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
