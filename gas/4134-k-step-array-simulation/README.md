# 4134. K-Step Array Simulation（GAS 版）

[LeetCode](https://leetcode.com/problems/k-step-array-simulation/)

## 思路

每一轮的更新只依赖上一轮的数组，因此用两份缓冲区交替读写：先按上一轮的值判断「严格大于左邻 +1」「不大于右邻 -1」，写进另一份缓冲区，再交换指针。重复 k 轮后拷到输出数组。

## GAS 要点

- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 `.section .note.GNU-stack,",@progbits` 标记栈不可执行。
- 两块 `.bss` 缓冲区用寄存器保存基址，每轮结束后交换两个寄存器即可，不需要逐元素拷贝。

## 复杂度

- 时间：O(n * k)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
