# 665. Non-decreasing Array

[LeetCode](https://leetcode.com/problems/non-decreasing-array/)

## 思路

最多允许修改一个元素，遇到下降时贪心选择修改位置。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
