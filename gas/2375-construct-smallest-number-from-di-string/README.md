# 2375. Construct Smallest Number From DI String（GAS 版）

[LeetCode](https://leetcode.com/problems/construct-smallest-number-from-di-string/)

## 思路

使用单调栈：

1. 依次把数字 `1, 2, 3, ...` 压入栈；
2. 每当遇到 `'I'` 或字符串结束时，把栈中所有数字弹出并写入结果。

这样连续的 `'D'` 会以逆序输出，而 `'I'` 处保持递增，整体既满足约束又是字典序最小的排列。数字 `1..9` 只有一位，直接转成字符写入静态缓冲区。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

