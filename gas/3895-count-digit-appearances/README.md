# 3895. Count Digit Appearances（GAS 版）

[LeetCode](https://leetcode.com/problems/count-digit-appearances/)

## 思路

对每个元素反复用 `div 10` 拆出末位，末位等于 `digit` 就累加；元素为 0 时单独判断是否统计 `0`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
