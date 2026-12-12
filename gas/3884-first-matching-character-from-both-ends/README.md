# 3884. First Matching Character From Both Ends（GAS 版）

[LeetCode](https://leetcode.com/problems/first-matching-character-from-both-ends/)

## 思路

先求字符串长度，再用左右双指针从两端向中间同步推进，返回第一对相等字符的左下标；双指针相遇（奇数长度的中点）也算相等，全部不匹配返回 -1。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
