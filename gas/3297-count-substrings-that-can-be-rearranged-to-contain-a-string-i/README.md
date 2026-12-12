# 3297. Count Substrings That Can Be Rearranged to Contain a String I（GAS 版）

[LeetCode](https://leetcode.com/problems/count-substrings-that-can-be-rearranged-to-contain-a-string-i/)

## 思路

子串的字母多重集合包含 word2 的字母多重集合即可重排得到 word2。
用滑动窗口维护窗口内各字母计数与「还缺的字母总数」，当缺口为 0 时，
以当前 left 开头、右端点从 right 到结尾的所有子串都合法，累加 `n - right`，
再收缩左端。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|word1| + |word2|)
- 空间：O(1)（26 个字母的计数）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
