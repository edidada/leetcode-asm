# 3720. Lexicographically Smallest Permutation Greater Than Target（GAS 版）

[LeetCode](https://leetcode.com/problems/lexicographically-smallest-permutation-greater-than-target/)

## 思路

从前往后枚举第一个与 target 不同的位置 i：要求 target[0..i-1] 都能用 s 的字符凑出来，然后在剩余字符里挑一个严格大于 target[i] 的最小字符放在 i，其余位置按升序填满，就得到以 i 为分界点的最小可行串。i 越大得到的串越小，所以一路往后取最后一个可行解即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(26n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
