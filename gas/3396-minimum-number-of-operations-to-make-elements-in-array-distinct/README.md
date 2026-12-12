# 3396. Minimum Number of Operations to Make Elements in Array Distinct（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-make-elements-in-array-distinct/)

## 思路

每次操作删除数组前 3 个元素。从 0 次操作开始，检查剩余后缀是否
所有元素互不相同；发现重复就再删除 3 个，直到后缀合法或为空。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n³)（n 较小，足够快）
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
