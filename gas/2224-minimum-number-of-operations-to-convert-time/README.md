# 2224. Minimum Number of Operations to Convert Time（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-convert-time/)

## 思路

把两个时间都换算成分钟，差值用 60/15/5/1 贪心分解。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

