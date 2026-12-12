# 3606. Coupon Code Validator（GAS 版）

[LeetCode](https://leetcode.com/problems/coupon-code-validator/)

## 思路

先校验标识符字符集与业务类别，再按类别顺序、类别内字典序做插入排序后返回。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
