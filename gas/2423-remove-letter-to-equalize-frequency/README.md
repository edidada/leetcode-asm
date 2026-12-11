# 2423. Remove Letter To Equalize Frequency（GAS 版）

[LeetCode](https://leetcode.com/problems/remove-letter-to-equalize-frequency/)

## 思路

先统计 26 个字母的出现次数。枚举每一个出现过的字母，假设删除其中一个，再检查剩余的非零频次是否全部相等。只要有一种删除方式成立就返回 `true`。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(26 · n)
- 空间：O(1)

