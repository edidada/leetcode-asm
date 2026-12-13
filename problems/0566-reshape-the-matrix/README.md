# 566. Reshape the Matrix

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：先判 `r*c == n*m`，不等则 `*returnSize = 0` 返回 `NULL`；否则 `malloc` 行指针数组与一块 `r*c` 连续内存，按原矩阵行优先顺序逐行拷贝，`returnColumnSizes` 全填 `c`。
- 复杂度：时间 O(n·m)，空间 O(n·m)。

## 测试

- `[[1,2],[3,4]] → 1×4`、`2×4` 非法返回空、`4×1` 竖排。