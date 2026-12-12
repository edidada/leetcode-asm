# 3258. Count Substrings That Satisfy K-Constraint I（GAS 版）

[LeetCode](https://leetcode.com/problems/count-substrings-that-satisfy-k-constraint-i/)

## 思路

枚举每个起点，向右扩展终点并维护 0、1 的计数。子串满足约束当且仅当 `zeros <= k` 或 `ones <= k`；当两者都超过 `k` 时，继续扩展也不可能满足，直接换下一个起点。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
