# 1441. Build an Array With Stack Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/build-an-array-with-stack-operations/)

## 思路

从 1 开始顺序入栈：等于当前目标值就只 Push 并前进目标指针，否则 Push 后立刻 Pop。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
