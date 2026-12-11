# 2810. Faulty Keyboard（GAS 版）

[LeetCode](https://leetcode.com/problems/faulty-keyboard/)

## 思路

维护一个输出缓冲区及其长度。普通字符直接追加到末尾；遇到 `'i'` 时双指针原地反转当前缓冲区内容。最后补上字符串结束符并返回静态缓冲区。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)（每次反转扫描当前长度）
- 空间：O(n)

