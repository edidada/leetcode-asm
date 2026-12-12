# 3903. Smallest Stable Index I（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-stable-index-i/)

## 思路

从右往左预处理后缀最小值数组，再从前往后维护前缀最大值；每个下标的不稳定度即二者之差，第一个 `<= k` 的下标就是答案，否则 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
