# 2433. Find The Original Array of Prefix Xor（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-original-array-of-prefix-xor/)

## 思路

由前缀异或的定义可得 `arr[0] = pref[0]`，且对 `i > 0` 有 `arr[i] = pref[i] ^ pref[i-1]`。顺序填充静态结果数组即可。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

