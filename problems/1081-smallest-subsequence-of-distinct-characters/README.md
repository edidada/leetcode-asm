# 1081. Smallest Subsequence of Distinct Characters

[LeetCode](https://leetcode.com/problems/smallest-subsequence-of-distinct-characters/)

## 思路

维护一个单调递增的栈，栈里是"当前最优的、字符互不相同的子序列"。

从左到右扫描字符串：

1. 该字符剩余次数减一；
2. 如果这个字符已经在栈里，直接跳过；
3. 否则只要「栈顶字符比它大」且「栈顶字符后面还会再出现」，就把栈顶弹掉（弹掉后它还能在后面补回来）；
4. 当前字符入栈。

扫描结束后栈里的内容就是字典序最小、且每个字符恰好出现一次的子序列。

## 复杂度

- 时间：O(n)
- 空间：O(1)（字母表大小）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。