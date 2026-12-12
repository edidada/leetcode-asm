# 1081. Smallest Subsequence of Distinct Characters（GAS 版）

[LeetCode](https://leetcode.com/problems/smallest-subsequence-of-distinct-characters/)

## 思路

维护一个单调递增的栈，栈里是"当前最优的、字符互不相同的子序列"。

从左到右扫描字符串：

1. 该字符剩余次数减一；
2. 如果这个字符已经在栈里，直接跳过；
3. 否则只要「栈顶字符比它大」且「栈顶字符后面还会再出现」，就把栈顶弹掉（弹掉后它还能在后面补回来）；
4. 当前字符入栈。

扫描结束后栈里的内容就是字典序最小、且每个字符恰好出现一次的子序列。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)（字母表大小）

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。