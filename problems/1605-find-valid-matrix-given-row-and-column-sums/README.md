# 1605. Find Valid Matrix Given Row and Column Sums

[LeetCode](https://leetcode.com/problems/find-valid-matrix-given-row-and-column-sums/)

## 思路

按行优先顺序贪心填：格子 `(i,j)` 取 `min(rowSum[i], colSum[j])`，再从两者中扣除。每步至少有一个约束被清零，因此最终各行、各列都精确满足。

## 复杂度

- 时间：O(mn)
- 空间：O(mn)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
