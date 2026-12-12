# 1004. Max Consecutive Ones III（GAS 版）

[LeetCode](https://leetcode.com/problems/max-consecutive-ones-iii/)

## 思路

滑动窗口：右端一直向右扩，同时统计窗口内 0 的个数；一旦超过 k 就移动左端直到 0 的个数回到 k 以内。每次窗口合法时用窗口长度更新答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。