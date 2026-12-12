# 3142. Check if Grid Satisfies Conditions（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-grid-satisfies-conditions/)

## 思路

按题意直接检查每个格子：若存在下方格子则必须相等；若存在右方格子则必须不等。
任意一处不满足就返回 false。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(mn)
- 空间：O(1)

