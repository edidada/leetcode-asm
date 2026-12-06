# 3722. Lexicographically Smallest String After Reverse

[LeetCode](https://leetcode.com/problems/lexicographically-smallest-string-after-reverse/)

## 思路

枚举“反转前 k 个”与“反转后 k 个”共 2n 种方案，逐一与当前最优串比较取字典序最小者。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
