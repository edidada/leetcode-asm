# 3931. Check Adjacent Digit Differences（GAS 版）

[LeetCode](https://leetcode.com/problems/check-adjacent-digit-differences/)

## 思路

顺序扫描，保留前一位数字，计算与当前位的差值绝对值，一旦超过 2 直接返回 false；单字符或空串视为满足。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
