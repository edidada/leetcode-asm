# 2554. Maximum Number of Integers to Choose From a Range I

[LeetCode](https://leetcode.com/problems/maximum-number-of-integers-to-choose-from-a-range-i/)

## 思路

用布尔数组标记 `[1, n]` 中出现在 `banned` 里的数。然后从 1 到 n 贪心选择：能选就选（选更小的数对总和更有利），一旦加入后总和超过 `maxSum` 就停止。

## 复杂度

- 时间：O(n + |banned|)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
