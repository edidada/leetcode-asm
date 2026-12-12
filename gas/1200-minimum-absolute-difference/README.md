# 1200. Minimum Absolute Difference（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-absolute-difference/)

## 思路

升序排序后最小差值必然出现在相邻元素之间；求出最小差值后再扫一遍，把所有满足的相邻对收集起来。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
