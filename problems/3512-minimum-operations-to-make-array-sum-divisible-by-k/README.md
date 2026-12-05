# 3512. Minimum Operations to Make Array Sum Divisible by K

[LeetCode](https://leetcode.com/problems/minimum-operations-to-make-array-sum-divisible-by-k/)

## 思路

每次操作只能把某个元素减 1，因此最少操作次数等于数组总和除以 `k` 的余数 `sum % k`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
