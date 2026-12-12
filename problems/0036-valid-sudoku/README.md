# 36. Valid Sudoku

[LeetCode](https://leetcode.com/problems/valid-sudoku/)

## 思路

行、列、9 个 3x3 宫各准备一个 9 位掩码（每个掩码占 1 个 dword），遍历 81 格：遇到非 `.` 的格子就把 `1 << (digit - 1)` 分别与行、列、宫掩码做 `test`，任一位已存在即返回 0，否则 `or` 进去。

宫下标用 `(r/3)*3 + c/3` 现算（两次 `div 3`）。三组掩码共 27 个 dword 放在栈上，进入函数用 `rep stosd` 清零，跨调用不残留。

## 复杂度

- 时间：O(81)，常数
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（含合法满盘、行/列/宫冲突用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
