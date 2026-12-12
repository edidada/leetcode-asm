# 3760. Maximum Substrings With Distinct Start（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-substrings-with-distinct-start/)

## 思路

每段的首字符互不相同，最多只能切出「不同字符个数」段，且按每个字符各起一段即可达到。答案为不同字符的个数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
