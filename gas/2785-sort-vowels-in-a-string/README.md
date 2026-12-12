# 2785. Sort Vowels in a String（GAS 版）

[LeetCode](https://leetcode.com/problems/sort-vowels-in-a-string/)

## 思路

先把元音单独收集起来做插入排序（大小写 ASCII 一起排），再按原字符串中元音的位置依次写回，辅音位保持不变。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
