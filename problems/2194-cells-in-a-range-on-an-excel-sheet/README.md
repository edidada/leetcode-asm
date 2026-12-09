# 2194. Cells in a Range on an Excel Sheet

[LeetCode](https://leetcode.com/problems/cells-in-a-range-on-an-excel-sheet/)

## 思路

解析出两端的列字母与行号，按列优先、行次之的顺序枚举，每个单元格写入字符池后收集指针。

## 复杂度

- 时间：O(单元格数)
- 空间：O(单元格数)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
