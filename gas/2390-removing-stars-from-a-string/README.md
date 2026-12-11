# 2390. Removing Stars From a String（GAS 版）

[LeetCode](https://leetcode.com/problems/removing-stars-from-a-string/)

## 思路

星号总是删除它左边最近的、尚未删除的字符，这正好是栈的行为：

- 遇到普通字符：入栈；
- 遇到 `'*'`：弹出栈顶。

扫描结束后栈中的字符就是答案，按顺序写入静态缓冲区。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

