# 1033. Moving Stones Until Consecutive（GAS 版）

[LeetCode](https://leetcode.com/problems/moving-stones-until-consecutive/)

## 思路

三颗石子排序成 `x < y < z`。

- **最小步数**：三颗已连续（两个间隔都是 1）为 0；任一间隔 ≤ 2 时可一步补上，否则需要 2 步。
- **最大步数**：每次都把最外侧的一颗挪到贴邻位置，一共 `z - x - 2` 步。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。