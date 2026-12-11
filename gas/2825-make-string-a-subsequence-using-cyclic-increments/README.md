# 2825. Make String a Subsequence Using Cyclic Increments（GAS 版）

[LeetCode](https://leetcode.com/problems/make-string-a-subsequence-using-cyclic-increments/)

## 思路

`str1` 中的每个字符可以保持不变，也可以循环加一（`'z'` 变成 `'a'`）。用两个指针分别扫描 `str1` 和 `str2`：当前字符能匹配 `str2` 的当前字符时匹配成功，`str2` 指针后移；无论是否匹配，`str1` 指针都后移。若 `str2` 扫描完则返回 true。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(1)

