# 3487. Maximum Unique Subarray Sum After Deletion（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-unique-subarray-sum-after-deletion/)

## 思路

可以删除任意多个元素。为了最大化剩余元素的和，只需保留所有正数并去重；如果没有正数，则保留最大的单个元素。

用一个 201 字节的标记数组记录已经加入和的正数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
