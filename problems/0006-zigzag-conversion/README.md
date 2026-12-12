# 6. Zigzag Conversion

[LeetCode](https://leetcode.com/problems/zigzag-conversion/)

## 思路

`numRows == 1` 或 `numRows >= 串长` 时直接拷贝；否则周期 `cycle = 2*numRows - 2`，按行拼接：每行第一个字符下标从 `row` 开始，以后每次 `i += cycle`；中间行（`0 < row < numRows-1`）还要再取 `i + cycle - 2*row`。

结果写入 `.bss` 里的 1024 字节静态缓冲（题面保证 `s.length <= 1000`）。

## 复杂度

- 时间：O(n)
- 空间：O(1)（静态输出缓冲）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
