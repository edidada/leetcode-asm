# 933. Number of Recent Calls（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-recent-calls/)

## 思路

用一个静态状态对象记录所有 ping 过的时间戳；每次 ping 顺带统计落在 `[t-3000, t]` 内的数量（时间戳单调递增，顺序扫描即可）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：每次 ping O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
