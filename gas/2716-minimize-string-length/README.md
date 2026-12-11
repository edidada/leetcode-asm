# 2716. Minimize String Length（GAS 版）

[LeetCode](https://leetcode.com/problems/minimize-string-length/)

## 思路

经过任意次删除后，每种字符最多只能保留一个，因此答案就是字符串中不同字符的种类数。用 256 字节的布尔数组去重计数。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

