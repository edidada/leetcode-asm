# 2839. Check if Strings Can be Made Equal With Operations I（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-strings-can-be-made-equal-with-operations-i/)

## 思路

允许的操作是交换下标 `i` 与 `i + 2`，所以偶数下标上的字符可以任意重排，奇数下标上的字符也可以任意重排，但两个集合互不影响。长度为 4 时，分别比较偶数组 `{s[0], s[2]}` 和奇数组 `{s[1], s[3]}` 的字符多重集是否一致。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)（长度固定为 4）
- 空间：O(1)

