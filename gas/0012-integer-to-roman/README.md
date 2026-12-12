# 12. Integer to Roman（GAS 版）

[LeetCode](https://leetcode.com/problems/integer-to-roman/)

## 思路

13 个「数值-符号」对按降序贪心，能减就减并追加符号（1 或 2 个字符），符号表按固定 2 字节步长存放，用 `ro_len` 区分单字符与双字符。

## GAS 要点

- 三张表放 `.rodata`：`ro_vals`（`.long`）、`ro_syms`（`.byte`，字符直接写 ASCII 数值）、`ro_len`（`.byte`）。
- 取符号表项用 `leaq (%rsi,%r9,2), %rbx`，一次算出 2 字节步长的地址。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.s`：GAS AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（1..3999 全量对拍，与 NASM 版共用）
