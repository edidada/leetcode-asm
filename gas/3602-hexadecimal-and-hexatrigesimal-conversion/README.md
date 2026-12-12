# 3602. Hexadecimal and Hexatrigesimal Conversion（GAS 版）

[LeetCode](https://leetcode.com/problems/hexadecimal-and-hexatrigesimal-conversion/)

## 思路

分别计算 `n²` 和 `n³`：前者不断除以 16 转换为十六进制，后者不断除以 36 转换为三十六进制。每段数字先逆序写入再翻转，最后把两段拼接在静态缓冲区中。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
