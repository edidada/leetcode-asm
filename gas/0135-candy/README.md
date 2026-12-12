# 135. Candy

[LeetCode](https://leetcode.com/problems/candy/)

## 思路

先每人 1 颗，从左到右、从右到左各修正一遍，最后求和。

## 复杂度

- 时间 O(n)，空间 O(n)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
