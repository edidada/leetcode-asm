# 462. Minimum Moves to Equal Array Elements II

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：排序后取中位数，答案即所有元素到中位数的距离之和（`qsort` 通过 PLT 调用，比较函数直接用差值）。
- 复杂度：时间 O(n log n)，空间 O(1)（原地排序）。

## 测试

- `[1,2,3]` → 2；`[1,10,2,9]` → 16；`[1,0,0,8,6]` → 14；单元素 → 0。