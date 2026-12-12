# 45. Jump Game II（GAS 版）

[LeetCode](https://leetcode.com/problems/jump-game-ii/)

## 思路

按层贪心：`farthest` 是本层能到的最远下标，扫描到本层右端点 `curEnd` 时步数加一、`curEnd = farthest`，只扫到倒数第二个元素。

## GAS 要点

- 全部状态放在调用者保存寄存器（`%r8`~`%r10`、`%ecx`），函数不需要栈帧，直接 `ret`。
- 循环边界用 `decl %eax` 事先算好 `n-1`，每轮只做一次 `cmpl`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.s`：GAS AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（含 500 组随机与 O(n²) 对拍，与 NASM 版共用）
