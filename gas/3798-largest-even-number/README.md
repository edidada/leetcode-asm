# 3798. Largest Even Number（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-even-number/)

## 思路

偶数必须以 2 结尾，保留到最后一个字符 '2' 的前缀即为最大偶数；没有 '2' 时返回空串。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
