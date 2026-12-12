# 3722. Lexicographically Smallest String After Reverse（GAS 版）

[LeetCode](https://leetcode.com/problems/lexicographically-smallest-string-after-reverse/)

## 思路

n <= 1000，直接枚举所有操作：对每个 k 试“翻转前 k 个”和“翻转后 k 个”，共 2n 个候选串，逐一和当前最优比较取最小即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
