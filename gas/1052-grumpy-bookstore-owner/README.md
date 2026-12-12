# 1052. Grumpy Bookstore Owner（GAS 版）

[LeetCode](https://leetcode.com/problems/grumpy-bookstore-owner/)

## 思路

分两部分统计：

1. 老板本来就不生气的分钟，客人一定满意，直接累加；
2. 老板生气的分钟，用长度为 `minutes` 的滑动窗口统计「如果这几分钟不生气」能多挽救的客人数，取窗口最大值。

答案 = 第 1 部分 + 第 2 部分的最大值。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。