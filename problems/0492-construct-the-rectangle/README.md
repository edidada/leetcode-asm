# 492. Construct the Rectangle

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：从 `floor(sqrt(area))` 向下找第一个能整除 `area` 的宽 `w`，则长为 `area/w`；宽用 64 位乘法比较大小，避免 32 位平方溢出。
- 复杂度：时间 O(√area)，空间 O(1)。

## 测试

- 4 → [2,2]；37 → [37,1]；122122 → [427,286]；1 → [1,1]。