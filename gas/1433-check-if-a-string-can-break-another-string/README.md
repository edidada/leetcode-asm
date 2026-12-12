# 1433. Check If a String Can Break Another String（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-a-string-can-break-another-string/)

## 思路

对两个字符串做计数排序，得到各自排序后的字符序列。

`s1` 能打碎 `s2` 的充要条件是排序后逐位 `s1[i] >= s2[i]`。用前缀和表述更省事：对任意字符阈值 `t`，`s1` 中 `<= t` 的字符数量不超过 `s2` 中的对应数量。

两个方向各检查一次，任一成立即为 `true`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 26)
- 空间：O(1)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
