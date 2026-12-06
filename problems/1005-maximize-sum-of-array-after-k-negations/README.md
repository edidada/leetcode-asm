# 1005. Maximize Sum Of Array After K Negations

[LeetCode](https://leetcode.com/problems/maximize-sum-of-array-after-k-negations/)

## 思路

值域只有 -100..100，用计数数组从最小的负数开始翻转，剩余的 k 只需看奇偶。

## 复杂度

- 时间：O(n + 200)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
