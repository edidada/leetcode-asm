# 3524. Find X Value of Array I（GAS 版）

[LeetCode](https://leetcode.com/problems/find-x-value-of-array-i/)

## 思路

去掉前缀和后缀后剩下的是任意连续子数组，于是问题变成统计乘积 mod k 为每个余数的子数组个数。k 很小（<=5），对每个右端点维护“以它结尾的子数组各余数的个数”cur[]：新余数 = (旧余数 * nums[i]) mod k，再加上单元素子数组，累加到答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(nk)
- 空间：O(k)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
