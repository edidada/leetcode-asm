# 1911. Maximum Alternating Subsequence Sum

[LeetCode](https://leetcode.com/problems/maximum-alternating-subsequence-sum/)

## 思路

设 `even` 为长度为偶数的子序列的最大交替和，`odd` 为长度为奇数的子序列的最大交替和。遍历每个元素 `x`：

- 把 `x` 接在奇数长度子序列后面：`even = max(even, odd + x)`
- 把 `x` 接在偶数长度子序列后面：`odd = max(odd, even - x)`

两者都用上一轮的值更新，答案即 `even`。由于元素和可能超过 32 位，全程使用 64 位寄存器。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
