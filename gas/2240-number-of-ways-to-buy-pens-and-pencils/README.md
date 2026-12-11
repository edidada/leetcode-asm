# 2240. Number of Ways to Buy Pens and Pencils（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-ways-to-buy-pens-and-pencils/)

## 思路

枚举买笔的数量 `i`（`0 <= i <= total / cost1`），剩下的钱可以买
`0..rest / cost2` 支铅笔，共 `rest / cost2 + 1` 种方案。把每个 `i` 的
方案数累加即可。答案用 64 位保存。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(total / cost1)
- 空间：O(1)

