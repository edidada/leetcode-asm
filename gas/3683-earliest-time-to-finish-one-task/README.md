# 3683. Earliest Time to Finish One Task（GAS 版）

[LeetCode](https://leetcode.com/problems/earliest-time-to-finish-one-task/)

## 思路

每个任务相互独立，任务 `i` 的完成时间是 `start[i] + duration[i]`。遍历所有任务，取完成时间的最小值即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
