# 3813. Vowel-Consonant Score（GAS 版）

[LeetCode](https://leetcode.com/problems/vowel-consonant-score/)

## 思路

逐字符判断：`a`..`z` 内且属于 `aeiou` 记元音，其余字母记辅音，空格与数字跳过；最后 `c > 0 ? v / c : 0`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
