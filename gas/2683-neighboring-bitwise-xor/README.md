# 2683. Neighboring Bitwise XOR（GAS 版）

[LeetCode](https://leetcode.com/problems/neighboring-bitwise-xor/)

## 思路

合法数组存在当且仅当 `derived` 全部元素的异或和为 0。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

