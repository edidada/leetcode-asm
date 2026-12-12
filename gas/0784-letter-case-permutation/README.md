# 784. Letter Case Permutation（GAS 版）

[LeetCode](https://leetcode.com/problems/letter-case-permutation/)

## 思路

设字符串中有 `r` 个字母，结果共 `2^r` 种。逐轮把已有结果翻倍复制，再对新增的每一份翻转一个字母（第 i 份翻转第 i 个字母），依次覆盖所有组合。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(2^r × n)
- 空间：O(2^r × n)

