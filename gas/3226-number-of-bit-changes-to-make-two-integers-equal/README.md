# 3226. Number of Bit Changes to Make Two Integers Equal（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-bit-changes-to-make-two-integers-equal/)

## 思路

只能把 `n` 的 1 改成 0。若 `k` 中存在 `n` 里为 0 的位，则不可能完成，返回 -1；否则需要改变的位数就是 `n XOR k` 中 1 的个数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
