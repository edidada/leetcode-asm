# 2215. Find the Difference of Two Arrays（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-difference-of-two-arrays/)

## 思路

对两个数组分别枚举：值不在对方数组里、且在自己结果里还没出现过时加入，最后两行各自返回。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n * m)
- 空间：O(n + m)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
