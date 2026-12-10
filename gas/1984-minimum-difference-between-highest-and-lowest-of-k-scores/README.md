# 1984. Minimum Difference Between Highest and Lowest of K Scores（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-difference-between-highest-and-lowest-of-k-scores/)

## 思路

排序后滑动长度为 k 的窗口，窗口首尾之差的最小值即答案。

## GAS 要点

- 排序用插入排序；窗口起点为 i-k+1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)
