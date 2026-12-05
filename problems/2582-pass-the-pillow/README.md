# 2582. Pass the Pillow

[LeetCode](https://leetcode.com/problems/pass-the-pillow/)

## 思路

枕头在 `1` 到 `n` 之间往返，一个完整周期为 `2 * (n - 1)`。令 `pos = time % cycle`：若 `pos < n` 则处于正向，位置为 `pos + 1`；否则处于反向，位置为 `cycle - pos + 1`。`n == 1` 时直接返回 1。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
