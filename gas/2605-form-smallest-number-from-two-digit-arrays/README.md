# 2605. Form Smallest Number From Two Digit Arrays（GAS 版）

[LeetCode](https://leetcode.com/problems/form-smallest-number-from-two-digit-arrays/)

## 思路

先用双重循环查找两个数组中最小的公共数字，若存在直接返回（一位数一定最小）。否则分别求两个数组的最小值，把较小者放在十位、较大者放在个位，得到最小的两位数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * m)
- 空间：O(1)

