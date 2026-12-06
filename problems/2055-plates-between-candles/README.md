# 2055. Plates Between Candles

[LeetCode](https://leetcode.com/problems/plates-between-candles/)

## 思路

预处理两个数组：`plates_prefix[i]` 表示前 i 个字符中的盘子数，`next_candle[i]` / `prev_candle[i]` 表示 i 左右最近蜡烛的位置。对查询 `[l, r]`，取区间内第一根和最后一根蜡烛，二者之间的盘子数用前缀和相减得到。

## 复杂度

- 时间：O(n + q)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
