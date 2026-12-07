# 2575. Find the Divisibility Array of a String

[LeetCode](https://leetcode.com/problems/find-the-divisibility-array-of-a-string/)

## 思路

从左到右维护当前前缀对 `m` 的余数：

```
rem = (rem * 10 + digit) % m
```

若某一位处理完后 `rem == 0`，说明该前缀能被 `m` 整除，答案该位置为 1，否则为 0。

由于 `m` 可达 `1e9`，乘法与取模用 64 位寄存器完成，避免溢出。

## 复杂度

- 时间：O(n)
- 空间：O(n)（静态结果缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
