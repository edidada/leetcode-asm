# 561. Array Partition

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：升序排序后两两相邻配对，和即为所有偶数下标元素之和（`qsort` 通过 PLT 调用）。
- 复杂度：时间 O(n log n)，空间 O(1)。

## 测试

- `[1,4,3,2]` → 4；`[6,2,6,5,1,2]` → 9；`[-1,-2]` → -2。