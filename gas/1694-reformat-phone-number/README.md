# 1694. Reformat Phone Number（GAS 版）

[LeetCode](https://leetcode.com/problems/reformat-phone-number/)

## 思路

先提取所有数字，再三位一组输出；最后剩余 4 位时拆成 2+2。

## GAS 要点

- 复制函数按 ecx 指定的个数搬运，同时推进输入与输出下标。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
