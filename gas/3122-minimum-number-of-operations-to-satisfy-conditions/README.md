# 3122. Minimum Number of Operations to Satisfy Conditions（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-satisfy-conditions/)

## 思路

最终每一列的所有格子必须相同，且相邻两列的数字不同。数字范围只有 0..9，
因此对每一列统计 0..9 的出现次数，把该列改成 v 的代价是 `m - freq[v]`。
随后做列间 DP：`dp[v]` 表示当前列取 v 时的最小操作数，转移时从上一列
所有不等于 v 的取值中取最小值。答案为最后一列 DP 的最小值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(mn + 100n)
- 空间：O(10)

