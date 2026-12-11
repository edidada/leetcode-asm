# 2606. Find the Substring With Maximum Cost（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-substring-with-maximum-cost/)

## 思路

先为 `'a'..'z'` 建立价值表，默认价值为字母序号，即 `a=1, b=2, ..., z=26`，
再用 `chars` 和 `vals` 覆盖。随后对字符串做 Kadane 最大子段和，当前和变成负数
时归零，因为允许取空子串。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|s| + |chars|)
- 空间：O(26)

