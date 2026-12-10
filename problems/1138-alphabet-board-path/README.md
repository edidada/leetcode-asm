# 1138. Alphabet Board Path

[LeetCode](https://leetcode.com/problems/alphabet-board-path/)

## 思路

棋盘是 6 行 5 列，字母 `c` 的坐标是 `((c-'a')/5, (c-'a')%5)`，起点在 `a`。

对每个目标字符，按固定顺序走：先把列往左移（`L`）、把行往上移（`U`），再把行往下（`D`）、列往右（`R`），最后补 `!`。

先左后下这个顺序保证经过 `z`（位于最左下角、右侧无格子）时不会撞到空位。

## 复杂度

- 时间：O(n)，路径总长不超过 11n
- 空间：O(n) 输出

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。