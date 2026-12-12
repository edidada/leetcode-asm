# 1250. Check If It Is a Good Array（GAS 版）

[LeetCode](https://leetcode.com/problems/check-if-it-is-a-good-array/)

## 思路

裴蜀定理：给定整数集合，存在整数系数 `x_i` 使 `Σ a_i·x_i = 1`，当且仅当整组的最大公约数为 1。

所以只需要从头到尾求一遍 gcd，判断最终结果是否等于 1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
