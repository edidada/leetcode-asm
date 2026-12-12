# 3298. Count Substrings That Can Be Rearranged to Contain a String II（GAS 版）

[LeetCode](https://leetcode.com/problems/count-substrings-that-can-be-rearranged-to-contain-a-string-ii/)

## 思路

与 3297 完全相同的滑动窗口做法：维护窗口字母计数和缺口数，缺口为 0 时
把 `n - right` 累加到答案并收缩左端。复杂度与字符串长度成线性，适用于 II 的
大数据范围。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(|word1| + |word2|)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
