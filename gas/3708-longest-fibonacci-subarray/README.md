# 3708. Longest Fibonacci Subarray（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-fibonacci-subarray/)

## 思路

一次扫描，维护「以当前元素结尾」的斐波那契子数组长度：若 `nums[i] == nums[i-1] + nums[i-2]` 则长度加一，否则重置为 2（长度 1、2 恒为斐波那契）。用 64 位比较避免两数相加溢出。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
