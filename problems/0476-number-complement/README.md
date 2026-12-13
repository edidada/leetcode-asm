# 476. Number Complement

[LeetCode](https://leetcode.com/problems/number-complement/)

## 思路

按最高有效位构造全 1 掩码，然后 `~num & mask`。

## 复杂度

- 时间 O(1)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
