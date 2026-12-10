# 2160. Minimum Sum of Four Digit Number After Splitting Digits（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-sum-of-four-digit-number-after-splitting-digits/)

## 思路

把四位数的四个数字取出后升序排序。要组成两个数使和最小，应把最小的两个数字放在十位、较大的两个放在个位，即 `10 * (a + b) + c + d`（`a ≤ b ≤ c ≤ d`）。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

