# 705. Design HashSet

结构体 `{ unsigned char *bits; }`：值域 0..1000000，用 125001 字节位图（`calloc` 清零）。

- `add`：`bits[key>>3] |= 1<<(key&7)`；
- `remove`：按位取反后与；
- `contains`：取出该位。

复杂度：O(1)。
