# 680. Valid Palindrome II（GAS 版）

[LeetCode](https://leetcode.com/problems/valid-palindrome-ii/)

## 思路

双指针；首次不匹配时分别尝试跳过左字符或右字符。

## GAS 要点

- .Lpal_range 复用的区间回文判定例程。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
