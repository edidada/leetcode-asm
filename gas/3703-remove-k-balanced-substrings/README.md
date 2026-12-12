# 3703. Remove K-Balanced Substrings（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-k-balanced-substrings/)

## 思路

用栈模拟：每读一个字符压栈，同时记录该位置结尾的连续 '(' 数和连续 ')' 数。只要栈顶至少 2k 个字符、末尾 k 个是 ')' 且再往前 k 个是 '('，就弹出这 2k 个字符；弹出后可能又形成新的 k-balanced，用 while 继续检查。最后栈里剩下的就是答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
