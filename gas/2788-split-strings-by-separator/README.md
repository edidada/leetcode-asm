# 2788. Split Strings by Separator（GAS 版）

[LeetCode](https://leetcode.com/problems/split-strings-by-separator/)

## 思路

逐字符扫描，遇到分隔符或串尾就把当前片段（非空时）拷入静态字符池并收集指针。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(总字符数)
- 空间：O(总字符数)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
