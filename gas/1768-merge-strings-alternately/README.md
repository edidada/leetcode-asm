# 1768. Merge Strings Alternately（GAS 版）

[LeetCode](https://leetcode.com/problems/merge-strings-alternately/)

## 思路

交替取两个字符串的字符放入静态缓冲区，再把较长串的剩余部分追加到末尾。

## GAS 要点

- 主循环同时推进两个游标，两个收尾循环互斥执行。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n+m)
- 空间：O(n+m)
