# 3734. Lexicographically Smallest Palindromic Permutation Greater Than Target（GAS 版）

[LeetCode](https://leetcode.com/problems/lexicographically-smallest-palindromic-permutation-greater-than-target/)

## 思路

回文排列完全由前一半决定（外加可能的中间字符），所以枚举“第一个和 target 不同的位置”只可能落在前半段或正中间。逐位尝试：前缀与 target 相同，在某个位置放一个严格更大的可用字符，其余按升序填满，拼成回文。位置越靠后得到的串越小，取最后一个可行解；中间位的比较单独判断。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(26n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
