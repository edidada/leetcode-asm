# 1760. Minimum Limit of Balls in a Bag（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-limit-of-balls-in-a-bag/)

## 思路

二分上限：装满大小为 x 的袋子需要 (x-1)/limit 次操作，总操作数不超过上限则答案可以更小。

## GAS 要点

- 二分的下界从 1 开始、上界取数组最大值，检查用整数除法。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)
