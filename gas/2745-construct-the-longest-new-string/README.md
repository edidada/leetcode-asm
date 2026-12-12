# 2745. Construct the Longest New String（GAS 版）

[LeetCode](https://leetcode.com/problems/construct-the-longest-new-string/)

## 思路

`AA` 与 `BB` 相邻会形成 `AAA`/`BBB`，所以两类块必须交替；`AB` 块自身合法，可插在任意位置当分隔。

设 `a = min(x, y)`、`b = max(x, y)`：交替最多用掉 `a` 对（`4a` 个字符），多出来的那一类最多再加 1 块（`+2`），最后把所有 `AB` 块接上（每块 `2` 个字符）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
