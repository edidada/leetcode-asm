# 3381. Maximum Subarray Sum With Length Divisible by K（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-subarray-sum-with-length-divisible-by-k/)

## 思路

设前缀和 `P[j] = nums[0] + ... + nums[j-1]`，子数组 `(i, j]` 的长度为
`j - i`。长度是 `k` 的倍数等价于 `i ≡ j (mod k)`。

因此对每个下标余数维护出现过的**最小前缀和**，遍历右端点 `j` 时，用
`P[j]` 减去同余下标的最小前缀和更新答案，然后再把 `P[j]` 计入该余数。
只用一维数组按余数滚动，答案为 `long long`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(k)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
