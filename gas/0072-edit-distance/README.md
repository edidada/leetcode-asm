# 72. Edit Distance（GAS 版）

[LeetCode](https://leetcode.com/problems/edit-distance/)

## 思路

256x256 二维 DP，行跨度固定 1024 字节便于位移寻址。

## GAS 要点

- -1028(%rbx,%r10,4) / -1024(...) / -4(...) 分别取斜上、上、左三格。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(m*n)
- 空间：O(m*n)
