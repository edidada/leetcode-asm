# 1958. Check if Move is Legal（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-move-is-legal/)

## 思路

沿 8 个方向扫描：相邻格必须是对方棋子，随后遇到己方棋子则该方向合法，遇到空格则该方向失败。

## GAS 要点

- 方向偏移表放在只读段；每次方向扫描都从落子点重新出发。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
