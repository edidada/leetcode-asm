# 2330. Valid Palindrome IV（GAS 版）

[LeetCode](https://leetcode.com/problems/valid-palindrome-iv/)

## 思路

双指针从两端向中间比较，统计不对称的字符对数。每次操作可以修改任意一个字符，因此只要错配对数不超过 2，就能把字符串变成回文串。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

