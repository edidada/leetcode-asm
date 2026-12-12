# 37. Sudoku Solver

[LeetCode](https://leetcode.com/problems/sudoku-solver/)

## 思路

先把所有空格坐标收进 .bss，再回溯：逐个空格尝试 '1'..'9'，用行/列/宫三个方向的一次扫描判断冲突（字符先存到 rbx，因为 div 会破坏 edx），失败则回退成 '.'。

## 复杂度

- 时间 O(9^空格数) 最坏，实际远小；空间 O(空格数)

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
