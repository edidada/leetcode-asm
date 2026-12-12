# 1616. Split Two Strings to Make Palindrome（GAS 版）

[LeetCode](https://leetcode.com/problems/split-two-strings-to-make-palindrome/)

## 思路

只需要考虑两种拼接：`a_prefix + b_suffix` 和 `b_prefix + a_suffix`。对每种拼接，用双指针从两端匹配两个字符串，一旦失配就检查剩下的中段（来自 `a` 或 `b`）本身是否为回文即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
