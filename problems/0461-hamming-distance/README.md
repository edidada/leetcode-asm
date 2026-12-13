# 461. Hamming Distance

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：两数异或后逐位统计 1 的个数。
- 复杂度：时间 O(1)（32 位），空间 O(1)。

## 测试

- `(1,4)` → 2；`(3,1)` → 1；`(0,0)` → 0；`(0,0x7fffffff)` → 31。