# 3925. Concatenate Array With Reverse（GAS 版）

[LeetCode](https://leetcode.com/problems/concatenate-array-with-reverse/)

## 思路

一次遍历写入两个位置：`ans[i] = nums[i]` 与 `ans[n-1-i+n] = nums[i]`，返回长度 `2n` 的静态缓冲区。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
