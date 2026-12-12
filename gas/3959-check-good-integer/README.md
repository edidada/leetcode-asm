# 3959. Check Good Integer（GAS 版）

[LeetCode](https://leetcode.com/problems/check-good-integer/)

## 思路

逐位取余并累加 `d*d - d`，等价于 `squareSum - digitSum`，最后判断是否 `>= 50`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
