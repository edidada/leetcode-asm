# 2434. Using a Robot to Print the Lexicographically Smallest String（GAS 版）

[LeetCode](https://leetcode.com/problems/using-a-robot-to-print-the-lexicographically-smallest-string/)

## 思路

先预处理后缀最小字符。机器人从左到右把字符压入栈，只要栈顶字符不大于剩余未处理部分的最小字符，就把它弹出并写入结果。这样能保证输出字典序最小。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

