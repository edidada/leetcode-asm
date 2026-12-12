# 832. Flipping an Image（GAS 版）

[LeetCode](https://leetcode.com/problems/flipping-an-image/)

## 思路

按 `out[i][j] = 1 - image[i][n-1-j]` 一次遍历完成"水平翻转 + 取反"，输出行与列大小信息一并填好。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n^2)

