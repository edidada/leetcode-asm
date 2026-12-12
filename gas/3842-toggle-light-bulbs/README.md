# 3842. Toggle Light Bulbs（GAS 版）

[LeetCode](https://leetcode.com/problems/toggle-light-bulbs/)

## 思路

开一个 1..100 的布尔表，按 bulbs 逐个异或，最后从 1 到 100 顺序收集仍为真的编号。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 100)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
