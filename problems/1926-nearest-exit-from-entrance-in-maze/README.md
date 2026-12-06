# 1926. Nearest Exit from Entrance in Maze

[LeetCode](https://leetcode.com/problems/nearest-exit-from-entrance-in-maze/)

## 思路

从入口开始做广度优先搜索，队列中保存编码后的格子位置 `r * cols + c` 与步数。逐层扩展，第一次走到边界上的空格时步数就是最短距离。入口本身即使位于边界也不算出口，因此只检查步数大于 0 的格子。用静态 `visited` 数组去重，无需修改输入的迷宫。

## 复杂度

- 时间：O(m·n)
- 空间：O(m·n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
