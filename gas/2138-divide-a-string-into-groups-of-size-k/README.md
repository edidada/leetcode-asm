# 2138. Divide a String Into Groups of Size k（GAS 版）

[LeetCode](https://leetcode.com/problems/divide-a-string-into-groups-of-size-k/)

## 思路

按 `ceil(len / k)` 算出组数，逐组从原串取字符，越界位置用 `fill` 补齐，每组写入字符池并收集指针。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
