# 50. Pow(x, n)

[LeetCode](https://leetcode.com/problems/powx-n/)

## 思路

负指数先把底数取倒数并把指数转成正数（用 64 位承接 INT_MIN），再做二进制快速幂。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
