# 2169. Count Operations to Obtain Zero

[LeetCode](https://leetcode.com/problems/count-operations-to-obtain-zero/)

## 思路

模拟题目描述的过程：只要两个数都非零，就把较大的数减去较小的数，并累加操作次数。

## 复杂度

- 时间：O(num1 + num2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
