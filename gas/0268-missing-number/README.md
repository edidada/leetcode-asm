# 268. Missing Number（GAS 版）

[LeetCode](https://leetcode.com/problems/missing-number/)

## 思路

把 `[0, n-1]` 的所有下标、数组中所有元素以及 `n` 一起异或，成对项抵消后即为缺失数字。

## GAS 要点

- `%ecx` 作循环变量，同时参与 `xorl %ecx, %eax` 累积下标。
- 循环结束后 `xorl %esi, %eax` 补上 `n`。

## 复杂度

- 时间：O(n)
- 空间：O(1)
