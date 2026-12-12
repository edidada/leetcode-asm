# 2369. Check if There is a Valid Partition For The Array（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-there-is-a-valid-partition-for-the-array/)

## 思路

线性 DP：`dp[i]` 表示前 `i` 个元素能否有效切分。转移只有三种切法——末尾取两个相同元素、三个相同元素、三个连续递增元素。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
