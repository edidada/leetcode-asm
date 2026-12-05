# 3674. Minimum Operations to Equalize Array

[LeetCode](https://leetcode.com/problems/minimum-operations-to-equalize-array/)

## 思路

统计每个值的出现次数并求最大频率 `maxFrequency`。当 `2 × maxFrequency > n` 时，最优做法是保留出现最多的值，删除其余 `n - maxFrequency` 个元素；否则返回 0。

## 复杂度

- 时间：O(n + V)，V 为值的范围
- 空间：O(V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
