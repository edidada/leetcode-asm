# 2864. Maximum Odd Binary Number（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-odd-binary-number/)

## 思路

二进制数要为奇数，最后一位必须是 `1`。为了让数值最大，应把高位尽量填 `1`：先放 `ones - 1` 个 `1`，再放全部 `0`，最后放一个 `1`。结果写入静态缓冲区。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)（输出缓冲区）

