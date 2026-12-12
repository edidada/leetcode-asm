# 3912. Valid Elements in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/valid-elements-in-an-array/)

## 思路

先反向预处理后缀最大值数组，再从前往后扫描，维护不含当前元素的前缀最大值；只要严格大于前者或后者即为有效元素，按原顺序写入静态缓冲区。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
