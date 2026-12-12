# 992. Subarrays with K Different Integers（GAS 版）

[LeetCode](https://leetcode.com/problems/subarrays-with-k-different-integers/)

## 思路

「恰好 k 个不同整数」不好直接滑窗，改求「最多 k 个」再相减：`atMost(k) - atMost(k-1)`。`atMost` 用双指针维护窗口内不同值个数，右指针每扩一格，就累加以右端结尾的合法子数组数 `right-left+1`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。