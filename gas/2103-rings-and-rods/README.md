# 2103. Rings and Rods（GAS 版）

[LeetCode](https://leetcode.com/problems/rings-and-rods/)

## 思路

每根杆用三位标志记录红、绿、蓝是否出现，最后统计三种颜色齐全的杆数。

## GAS 要点

- 输入是「颜色字符 + 杆编号」两字符一组；标志值 0x010101 表示齐全。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
