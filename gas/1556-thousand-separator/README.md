# 1556. Thousand Separator（GAS 版）

[LeetCode](https://leetcode.com/problems/thousand-separator/)

## 思路

逐位取出十进制数字，从高位到低位每三位插入一个点号。

## GAS 要点

- 低位先压栈，再倒序输出；第一组大小取位数对 3 取余，余 0 则为 3。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(log n)
