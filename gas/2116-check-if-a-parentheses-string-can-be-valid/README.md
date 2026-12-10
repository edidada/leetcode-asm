# 2116. Check if a Parentheses String Can Be Valid（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-a-parentheses-string-can-be-valid/)

## 思路

长度必须为偶数；正向把可改位当左括号、反向把可改位当右括号，两个方向都不能出现负数余额。

## GAS 要点

- 正向遇右括号减一后为负即失败；反向对称处理。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
