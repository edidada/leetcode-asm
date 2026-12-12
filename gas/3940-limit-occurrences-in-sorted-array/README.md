# 3940. Limit Occurrences in Sorted Array（GAS 版）

[LeetCode](https://leetcode.com/problems/limit-occurrences-in-sorted-array/)

## 思路

利用已排序特性一次扫描：与前一元素不同就重置计数，否则累加；计数未达 `k` 才写入结果，最后设置 `*returnSize`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
