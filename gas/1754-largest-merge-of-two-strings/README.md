# 1754. Largest Merge Of Two Strings（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-merge-of-two-strings/)

## 思路

双指针贪心：比较两个剩余后缀的字典序，取较大后缀的首字符。

## GAS 要点

- 比较用两个只读游标逐字节进行，原指针只在真正取字符时前进；后缀相同时任取其一。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n+m)^2)
- 空间：O(n+m)
