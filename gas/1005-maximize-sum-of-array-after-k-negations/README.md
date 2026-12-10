# 1005. Maximize Sum Of Array After K Negations（GAS 版）

[LeetCode](https://leetcode.com/problems/maximize-sum-of-array-after-k-negations/)

## 思路

值域仅 -100..100，用计数数组从最小负数开始翻转，剩余 k 只看奇偶。

## GAS 要点

- 翻转等价于把计数搬到相反数并把总和加上 -2v。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n + 201)
- 空间：O(1)
