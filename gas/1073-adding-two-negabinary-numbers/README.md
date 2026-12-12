# 1073. Adding Two Negabinary Numbers（GAS 版）

[LeetCode](https://leetcode.com/problems/adding-two-negabinary-numbers/)

## 思路

两个 -2 进制数按位相加，得到的和 `s`（含进位）要转成 -2 进制的一位：

- 当前位：`bit = s & 1`（-2 进制下最低位仍然只由奇偶决定）
- 进位：`s = bit + (-2) * carry` ⟹ `carry = (bit - s) / 2`

因为 `bit - s` 一定是偶数，用算术右移一位即可精确除 2。循环直到两个数组都读完且进位为 0，最后去掉高位多余的 0（至少保留一位）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + m)
- 空间：O(n + m)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。