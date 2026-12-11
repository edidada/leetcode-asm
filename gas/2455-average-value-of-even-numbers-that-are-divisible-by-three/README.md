# 2455. Average Value of Even Numbers That Are Divisible by Three（GAS 版）

[LeetCode](https://leetcode.com/problems/average-value-of-even-numbers-that-are-divisible-by-three/)

## 思路

遍历数组，筛出既是偶数又能被 3 整除的元素并累加、计数，最后用总和除以个数得到整数平均值。没有满足条件的元素时返回 0。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

