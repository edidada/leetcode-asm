# 2396. Strictly Palindromic Number（GAS 版）

[LeetCode](https://leetcode.com/problems/strictly-palindromic-number/)

## 思路

不存在严格回文数。对任意 `n >= 5`，在 `n - 2` 进制下 `n` 表示为 `"12"`，不是回文；`n = 4` 在 2 进制下是 `"100"`，也不是回文。因此恒返回 `false`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

