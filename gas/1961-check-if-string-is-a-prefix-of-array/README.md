# 1961. Check If String Is a Prefix of Array（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-string-is-a-prefix-of-array/)

## 思路

按顺序拼接单词并与 s 同步比较，s 必须恰好在某个单词结束时用完。

## GAS 要点

- 单词中途结束即判否；所有单词用完后再检查 s 是否也结束。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
