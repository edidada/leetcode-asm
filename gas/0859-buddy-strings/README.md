# 859. Buddy Strings（GAS 版）

[LeetCode](https://leetcode.com/problems/buddy-strings/)

## 思路

长度必须相同。统计不匹配位置：恰好 2 个时检查字符交叉相等；0 个时必须存在重复字符（可互换两个相同字符）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
