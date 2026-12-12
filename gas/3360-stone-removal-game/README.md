# 3360. Stone Removal Game（GAS 版）

[LeetCode](https://leetcode.com/problems/stone-removal-game/)

## 思路

Alice 先移除 10 块，Bob 移除 9 块，之后交替递减 1。循环模拟，
无法完成当前轮所需数量时停止，最后一步由 Alice 完成则她获胜。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(√n)（移除数量为递减等差数列）
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
