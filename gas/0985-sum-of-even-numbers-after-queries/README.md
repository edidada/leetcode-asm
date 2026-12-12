# 985. Sum of Even Numbers After Queries（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-of-even-numbers-after-queries/)

## 思路

先算出偶数总和，之后每个查询只更新单点：减去旧的偶数贡献、写入新值、再加回新的偶数贡献，`O(1)` 得到本次答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + q)
- 空间：O(q)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
