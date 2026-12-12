# 3461. Check if Digits Are Equal in String After Operations I（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-digits-are-equal-in-string-after-operations-i/)

## 思路

把字符串复制到静态缓冲区，反复用相邻两位之和模 10 覆盖前一位，
每轮长度减一，直到只剩两位，判断这两位是否相等。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
