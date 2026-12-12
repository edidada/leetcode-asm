# 4034. Minimum Bishop Moves to Reach Target（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-bishop-moves-to-reach-target/)

## 思路

先比较两点 `(r+c)` 的奇偶，不同色不可达；相同时判同点、同对角线（1 步）或其余情况（2 步）。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
