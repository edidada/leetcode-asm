# 343. Integer Break

[LeetCode](https://leetcode.com/problems/integer-break/)

## 思路

贪心尽量拆 3；余 1 时把 3+1 换成 2+2，余 2 时再乘 2。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
