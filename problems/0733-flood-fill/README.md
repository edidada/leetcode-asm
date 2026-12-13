# 733. Flood Fill

[LeetCode](https://leetcode.com/problems/flood-fill/)

## 思路

记住起点原色，按四邻域 BFS 把连通且颜色等于原色的格子改成新颜色。原色等于新色时直接返回，避免死循环。

## 复杂度

- 时间 O(m·n)，空间 O(m·n)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
