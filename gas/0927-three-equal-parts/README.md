# 927. Three Equal Parts（GAS 版）

[LeetCode](https://leetcode.com/problems/three-equal-parts/)

## 思路

1 的总数必须能被 3 整除。把 1 按数量均分成三段，各自从第一个 1 开始逐位比较（末尾的 0 归最后一段），全部相同则返回分界下标。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
