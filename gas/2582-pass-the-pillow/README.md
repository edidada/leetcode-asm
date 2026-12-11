# 2582. Pass the Pillow（GAS 版）

[LeetCode](https://leetcode.com/problems/pass-the-pillow/)

## 思路

枕头在 `1` 到 `n` 之间往返，一个完整周期为 `2 * (n - 1)`。令 `pos = time % cycle`：若 `pos < n` 则处于正向，位置为 `pos + 1`；否则处于反向，位置为 `cycle - pos + 1`。`n == 1` 时直接返回 1。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

