# 1267. Count Servers that Communicate（GAS 版）

[LeetCode](https://leetcode.com/problems/count-servers-that-communicate/)

## 思路

先统计每行、每列各有多少台服务器。

再遍历所有服务器：只要它所在行或所在列的数量大于 1，就能与别的服务器通信，计入答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(m·n)
- 空间：O(m + n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
