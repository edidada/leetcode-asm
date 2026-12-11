# 2778. Sum of Squares of Special Elements（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-squares-of-special-elements/)

## 思路

按下标 1 到 n 遍历，若 `n % i == 0`（即 i 整除 n），把 `nums[i-1]` 的平方累加到答案中。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

