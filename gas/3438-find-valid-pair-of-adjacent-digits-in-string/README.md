# 3438. Find Valid Pair of Adjacent Digits in String（GAS 版）

[LeetCode](https://leetcode.com/problems/find-valid-pair-of-adjacent-digits-in-string/)

## 思路

先统计每个数字在字符串中出现的次数，再扫描相邻字符。若两个数字不同，
且它们各自的出现次数恰好等于自身数字，就返回这一对；否则返回空串。
结果写入静态缓冲区。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
