# 2023. Number of Pairs of Strings With Concatenation Equal to Target（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-pairs-of-strings-with-concatenation-equal-to-target/)

## 思路

枚举所有有序数对，先比较总长度再逐字符比较拼接结果是否等于 target。

## GAS 要点

- 长度不匹配立即跳过；比较分前后两段进行，避免真的构造新字符串。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 * L)
- 空间：O(1)
