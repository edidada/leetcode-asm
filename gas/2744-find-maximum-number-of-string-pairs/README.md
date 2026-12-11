# 2744. Find Maximum Number of String Pairs（GAS 版）

[LeetCode](https://leetcode.com/problems/find-maximum-number-of-string-pairs/)

## 思路

每个字符串长度都为 2。枚举所有下标对 `i < j`，若 `words[i][0] == words[j][1]` 且 `words[i][1] == words[j][0]`，说明两者互为反转，配对数加一。每个字符串最多使用一次，枚举时天然满足。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)

