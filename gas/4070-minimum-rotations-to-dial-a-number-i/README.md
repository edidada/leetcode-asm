# 4070. Minimum Rotations to Dial a Number I（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-rotations-to-dial-a-number-i/)

## 思路

圆盘上两数字间最短距离为 `min(|a-b|, 10-|a-b|)`，指针初始在 0，逐位累加。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|s|)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
