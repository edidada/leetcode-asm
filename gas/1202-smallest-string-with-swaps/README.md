# 1202. Smallest String With Swaps（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-string-with-swaps/)

## 思路

下标之间「可以互换」的关系具有传递性，所以用并查集把所有 `pairs` 合并成若干连通块。

同一个连通块内的字符可以通过若干次交换排成任意顺序。因此对每个块：统计块内字符出现次数，然后按下标升序，每次填块内剩下的最小字符——这样整串字典序最小。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n·α(n) + 26n)
- 空间：O(26n)（静态计数表）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。