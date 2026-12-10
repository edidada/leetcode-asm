# 2075. Decode the Slanted Ciphertext（GAS 版）

[LeetCode](https://leetcode.com/problems/decode-the-slanted-ciphertext/)

## 思路

把字符串按行填入 rows 乘 cols 矩阵，再从第一行每个起点沿右下方向读对角线，最后去掉末尾空格。

## GAS 要点

- 对角线用行列同时递增遍历；末尾空格逐个回退。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
