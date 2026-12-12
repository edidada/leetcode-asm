# 3106. Lexicographically Smallest String After Operations With Constraint（GAS 版）

[LeetCode](https://leetcode.com/problems/lexicographically-smallest-string-after-operations-with-constraint/)

## 思路

字母表首尾相接，把字符 `c` 改成 `'a'` 的代价是 `min(c-'a', 26-(c-'a'))`。为了让字典序最小，从左到右贪心：若剩余预算足够把当前字符改成 `'a'`，就改成 `'a'`；否则用剩余预算把当前字符尽量减小，预算耗尽后结束。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

