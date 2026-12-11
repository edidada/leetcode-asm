# 2697. Lexicographically Smallest Palindrome（GAS 版）

[LeetCode](https://leetcode.com/problems/lexicographically-smallest-palindrome/)

## 思路

双指针从两端向中间，把每一对字符都改成两者中较小的那个。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

