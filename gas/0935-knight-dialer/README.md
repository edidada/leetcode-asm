# 935. Knight Dialer（GAS 版）

[LeetCode](https://leetcode.com/problems/knight-dialer/)

## 思路

标准计数 DP：`a[d]` 表示长度为当前步数、末位是数字 d 的方案数，转移时把 `a[d]` 加到棋盘的 4 个可达邻居上（数字 5 没有后继），取模 1e9+7；滚动 n-1 轮后求和。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
