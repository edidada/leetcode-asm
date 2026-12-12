# 3913. Sort Vowels by Frequency（GAS 版）

[LeetCode](https://leetcode.com/problems/sort-vowels-by-frequency/)

## 思路

扫描一遍统计 `a/e/i/o/u` 的频次和首次出现下标；按频次降序、同频次按首次位置升序逐个取出元音，拼成等长的字符序列，再顺次覆盖原串的元音位。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
