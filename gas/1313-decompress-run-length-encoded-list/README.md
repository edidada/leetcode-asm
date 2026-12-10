# 1313. Decompress Run-Length Encoded List（GAS 版）

[LeetCode](https://leetcode.com/problems/decompress-run-length-encoded-list/)

## 思路

每两个数为一组 (freq, val)，把 val 重复 freq 次写入结果。

## GAS 要点

- 内层用 decl 循环展开重复值；输入下标每次加 2。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 输出长度)
- 空间：O(输出长度)
