# 3020. Find the Maximum Number of Elements in Subset

[LeetCode](https://leetcode.com/problems/find-the-maximum-number-of-elements-in-subset/)

## 思路

合法子集可以排列成 `[x, x^2, x^4, ..., x^4, x^2, x]` 的回文形式。排序后统计每个值出现次数，对每个不同的 `x` 沿平方链向上走：中间层需要两个元素才能继续，峰值只需要一个元素。`x = 1` 特殊处理，取不超过出现次数的最大奇数。

## 复杂度

- 时间：O(n log n + n log n log log V)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
