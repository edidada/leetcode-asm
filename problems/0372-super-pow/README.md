# 372. Super Pow

[LeetCode](https://leetcode.com/problems/super-pow/)

## 思路

指数以十进制数字数组给出，按 `a^(10*x+d) = (a^x)^10 * a^d` 逐位推进：每读一位先把结果自乘十次幂，再乘 `a^digit`，全程对 1337 取模。快速幂只做 32 位乘法（底数 < 1337）。

## 复杂度

- 时间：O(bSize * log 10)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。