# 3379. Transformed Array（GAS 版）

[LeetCode](https://leetcode.com/problems/transformed-array/)

## 思路

对每个下标 `i`，把 `i + nums[i]` 映射回 `0..n-1`：

`result[i] = nums[((i + nums[i]) % n + n) % n]`

使用带符号取模并修正负数，即可 O(1) 处理每个位置。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
