# 6. Zigzag Conversion（GAS 版）

[LeetCode](https://leetcode.com/problems/zigzag-conversion/)

## 思路

`numRows == 1` 或 `numRows >= 串长` 时直接拷贝；否则周期 `cycle = 2*numRows - 2`，按行拼接：行首字符下标从 `row` 开始，此后每次 `i += cycle`；中间行还要再取 `i + cycle - 2*row`。

## GAS 要点

- 输出缓冲放在 `.bss`（`.space 1024`），用 `leaq cv_buf(%rip), %rbx` 取地址，符合 PIE 要求。
- 内层循环用 `movslq` 把 32 位下标扩到 64 位再参与寻址。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（与 NASM 版共用）
