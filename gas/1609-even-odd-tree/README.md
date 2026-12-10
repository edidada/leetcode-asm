# 1609. Even Odd Tree（GAS 版）

[LeetCode](https://leetcode.com/problems/even-odd-tree/)

## 思路

按层 BFS：偶数层要求奇数且严格递增，奇数层要求偶数且严格递减。

## GAS 要点

- 队列用 8 字节元素存指针；用本层结束位置区分层边界，prev 与 have_prev 跟踪前缀。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
