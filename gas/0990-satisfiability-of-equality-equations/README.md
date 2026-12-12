# 990. Satisfiability of Equality Equations（GAS 版）

[LeetCode](https://leetcode.com/problems/satisfiability-of-equality-equations/)

## 思路

等式具有传递性，用并查集处理 26 个小写字母。第一遍把所有 `a==b` 的字母对合并；第二遍逐个检查 `a!=b`，若两端已在同一集合则矛盾，返回 false。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n·α(26))
- 空间：O(26)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。