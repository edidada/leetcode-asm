# 3894. Traffic Signal Color

[LeetCode](https://leetcode.com/problems/traffic-signal-color/)

## 思路

零判断 + 边界判断三段式：先判 0 与 30，再判 `30 < timer <= 90`，其余落到 `Invalid`。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
