# 1138. Alphabet Board Path（GAS 版）

[LeetCode](https://leetcode.com/problems/alphabet-board-path/)

## 思路

棋盘是 6 行 5 列，字母 `c` 的坐标是 `((c-'a')/5, (c-'a')%5)`，起点在 `a`。

对每个目标字符，按固定顺序走：先把列往左移（`L`）、把行往上移（`U`），再把行往下（`D`）、列往右（`R`），最后补 `!`。

先左后下这个顺序保证经过 `z`（位于最左下角、右侧无格子）时不会撞到空位。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)，路径总长不超过 11n
- 空间：O(n) 输出

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。