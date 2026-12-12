# 3823. Reverse Letters Then Special Characters in a String（GAS 版）

[LeetCode](https://leetcode.com/problems/reverse-letters-then-special-characters-in-a-string/)

## 思路

按类别分两轮各做一次双指针交换：第一轮只在字母位置之间反转，第二轮只在非字母位置之间反转。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
