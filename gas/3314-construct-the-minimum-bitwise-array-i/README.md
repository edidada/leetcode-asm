# 3314. Construct the Minimum Bitwise Array I（GAS 版）

[LeetCode](https://leetcode.com/problems/construct-the-minimum-bitwise-array-i/)

## 思路

对每个 `nums[i]` 从小到大枚举 `x`，检查 `x | (x + 1)` 是否等于 `nums[i]`。
找不到则填 -1。本题数值范围很小，暴力即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n · V)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
