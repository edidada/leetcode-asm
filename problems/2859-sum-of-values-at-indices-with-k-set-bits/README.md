# 2859. Sum of Values at Indices With K Set Bits

[LeetCode](https://leetcode.com/problems/sum-of-values-at-indices-with-k-set-bits/)

## 思路

遍历每个下标 `i`，逐位统计 `i` 的二进制表示中 1 的个数。若个数恰好等于 `k`，就把 `nums[i]` 加入答案。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
