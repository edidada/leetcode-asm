# 2177. Find Three Consecutive Integers That Sum to a Given Number（GAS 版）

[LeetCode](https://leetcode.com/problems/find-three-consecutive-integers-that-sum-to-a-given-number/)

## 思路

三个连续整数之和等于中间数的 3 倍：`num % 3 == 0` 时解为 `[q-1, q, q+1]`，否则无解返回长度为 0。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
