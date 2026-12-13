# 174. Dungeon Game

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：逆向 DP。`hp[i][j] = max(1, min(hp[i+1][j], hp[i][j+1]) - d[i][j])`，单行滚动，越界取极大值。
- 复杂度：时间 O(m·n)，空间 O(n)。

## 测试

- 官方三行用例，期望 7；单格 `0` 期望 1；单行 `-3 5` 期望 4。