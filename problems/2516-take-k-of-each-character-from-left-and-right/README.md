# 2516. Take K of Each Character From Left and Right

[LeetCode](https://leetcode.com/problems/take-k-of-each-character-from-left-and-right/)

## 思路

从左右两端取字符，可以等价地看成在字符串中间留下一个连续区间：
区间内某种字符的数量不能超过该字符总数减去 `k`。留下区间越长，取走的
字符越少。

于是用滑动窗口求满足“每种字符频次不超过 `总数 - k`”的最长区间，
答案为 `n - 最长区间长度`。若任一字符总数不足 `k`，返回 -1。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
