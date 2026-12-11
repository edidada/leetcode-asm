# 2325. Decode the Message（GAS 版）

[LeetCode](https://leetcode.com/problems/decode-the-message/)

## 思路

遍历 `key`，按字母第一次出现的顺序建立替换表：第 1 个新字母映射为 `a`，第 2 个映射为 `b`，以此类推。然后逐字符解码 `message`，空格保持不变，结果写入静态缓冲区。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|key| + |message|)
- 空间：O(1)

