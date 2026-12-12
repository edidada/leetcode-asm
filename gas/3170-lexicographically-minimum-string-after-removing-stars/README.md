# 3170. Lexicographically Minimum String After Removing Stars（GAS 版）

[LeetCode](https://leetcode.com/problems/lexicographically-minimum-string-after-removing-stars/)

## 思路

每个 '*' 都要删掉它左边某个最小的字母；当有多个最小字母时删最靠右的那个（这样左边保留的字母字典序更小）。用 26 个栈记录每个字母出现的位置（用链表 prev 串起来），遇到 '*' 找最小的非空字母栈顶，标记其位置被删除，同时标记该 '*' 也被删除。最后把未删除字符压缩输出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(26n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.

