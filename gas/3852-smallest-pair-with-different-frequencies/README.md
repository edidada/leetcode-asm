# 3852. Smallest Pair With Different Frequencies（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-pair-with-different-frequencies/)

## 思路

排序后按值分块，`x` 取最小块的取值；再从下一块起按值升序寻找第一个频次与 `f0` 不同的块作为 `y`，找不到就返回 `[-1, -1]`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
