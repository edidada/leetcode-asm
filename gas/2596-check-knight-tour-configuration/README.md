# 2596. Check Knight Tour Configuration（GAS 版）

[LeetCode](https://leetcode.com/problems/check-knight-tour-configuration/)

## 思路

先遍历棋盘，记录每个编号所在的行和列。然后从编号 1 开始，依次检查每个编号与
前一个编号的位置差是否为 `(1,2)` 或 `(2,1)`。编号 0 必须位于左上角。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n²)

