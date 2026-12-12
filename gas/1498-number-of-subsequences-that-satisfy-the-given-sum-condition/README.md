# 1498. Number of Subsequences That Satisfy the Given Sum Condition（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-subsequences-that-satisfy-the-given-sum-condition/)

## 思路

先排序。子序列的最小值、最大值就是所选元素的极值，因此用双指针：

- `nums[lo] + nums[hi] <= target` 时，以 `nums[lo]` 为最小值的合法子序列共有 `2^(hi-lo)` 个（中间元素任选），累加后 `lo++`；
- 否则 `hi--`。

`2^k mod 1e9+7` 预先递推；累加时同样取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
