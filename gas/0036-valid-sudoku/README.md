# 36. Valid Sudoku（GAS 版）

[LeetCode](https://leetcode.com/problems/valid-sudoku/)

## 思路

行、列、9 个宫各用一个 9 位掩码（dword），遍历 81 格，非 `.` 时把 `1 << (digit-1)` 分别 `test`/`or` 进三组掩码，冲突即返回 0。

## GAS 要点

- 27 个 dword 的掩码组在栈上（`subq $112, %rsp`），入口 `movl $27, %ecx` + `rep stosd` 清零。
- 宫下标 `(r/3)*3 + c/3` 用两次 `divl %ecx` 现算；`testl %r15d, (%rax)` 是「寄存器对内存」的写法，汇编器自动判宽。

## 复杂度

- 时间：O(81)
- 空间：O(1)

## 文件

- `solution.s`：GAS AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（与 NASM 版共用）
