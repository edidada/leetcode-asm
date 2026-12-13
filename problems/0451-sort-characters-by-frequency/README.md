# 451. Sort Characters By Frequency

[LeetCode](https://leetcode.com/problems/sort-characters-by-frequency/)

## 思路

统计每个字符出现次数，然后每轮挑出当前频次最大（同频取 ASCII 更小）的字符，按次数重复追加，写回静态缓冲区。

## 复杂度

- 时间：O(n + 128 × 字符种数)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。