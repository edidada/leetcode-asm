# 419. Battleships in a Board

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：利用「战舰互不相邻」的约束，只统计自身为 `X` 且上方、左方都不是 `X` 的格子。
- 复杂度：时间 O(m·n)，空间 O(1)。

## 测试

- 官方样例 → 2；交叉样例 → 5；全空 → 0。