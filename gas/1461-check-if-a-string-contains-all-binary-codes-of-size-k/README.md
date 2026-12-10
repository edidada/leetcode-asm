# 1461. Check If a String Contains All Binary Codes of Size K（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-a-string-contains-all-binary-codes-of-size-k/)

## 思路

统计所有长度为 k 的子串对应的二进制值并去重，最终应恰好有 2^k 个不同值。

## GAS 要点

- 窗口值逐位左移累加；用 1MB 字节表做去重，并先用窗口数做剪枝。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n*k)
- 空间：O(2^k)
