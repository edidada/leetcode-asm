# 1408. String Matching in an Array（GAS 版）

[LeetCode](https://leetcode.com/problems/string-matching-in-an-array/)

## 思路

枚举每个词作为候选，再枚举另一个词做朴素子串匹配，命中就收集该词。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 * L^2)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
