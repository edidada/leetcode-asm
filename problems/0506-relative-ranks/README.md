# 506. Relative Ranks

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：对「下标数组」按分数降序排序（比较函数通过 `qsort` 回调，全局保存分数数组指针），再按名次生成字符串：前三名返回固定串，其余用整数转字符串（原地逆序写数字）。
- 复杂度：时间 O(n log n)，空间 O(n)。

## 测试

- `[5,4,3,2,1]` → Gold/Silver/Bronze/4/5；`[10,3,8,9,4]` → Gold/5/Bronze/Silver/4。