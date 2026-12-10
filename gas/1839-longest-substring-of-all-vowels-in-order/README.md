# 1839. Longest Substring Of All Vowels in Order（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-substring-of-all-vowels-in-order/)

## 思路

扫描字符组，组内字符非递减，只有以 a 开头且集齐 a、e、i、o、u 的组才合法。

## GAS 要点

- 用组内不同字符数判断是否集齐五个元音；字符递减即组结束。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
