# 2469. Convert the Temperature（GAS 版）

[LeetCode](https://leetcode.com/problems/convert-the-temperature/)

## 思路

按公式直接算：开尔文为 `C + 273.15`，华氏为 `C * 1.8 + 32`，用 SSE2 双精度指令完成。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
