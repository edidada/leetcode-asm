# 3106. Lexicographically Smallest String After Operations With Constraint

[LeetCode](https://leetcode.com/problems/lexicographically-smallest-string-after-operations-with-constraint/)

## 思路

字母表首尾相接，把字符 `c` 改成 `'a'` 的代价是 `min(c-'a', 26-(c-'a'))`。为了让字典序最小，从左到右贪心：若剩余预算足够把当前字符改成 `'a'`，就改成 `'a'`；否则用剩余预算把当前字符尽量减小，预算耗尽后结束。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
