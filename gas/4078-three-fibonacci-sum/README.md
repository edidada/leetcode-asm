# 4078. Three Fibonacci Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/three-fibonacci-sum/)

## 思路

连续三项之和恒等于 `2 * F(k+2)`，所以先判偶数，再看 `n/2` 是否落在斐波那契数列里。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
