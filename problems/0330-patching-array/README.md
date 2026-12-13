# 330. Patching Array

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：贪心维护 `miss`（当前可覆盖 `[1, miss)`）。`nums[i] <= miss` 时用它把区间扩到 `miss+nums[i]`，否则必须补 `miss` 本身，计数加一。
- 复杂度：时间 O(n + log target)，空间 O(1)。用 64 位避免 `miss` 相加溢出。

## 测试

- `[1,3], n=6` → 1；`[1,5,10], n=20` → 2；`[1,2,2], n=5` → 0；`[1,2,31,33], n=2^31-1` → 28。