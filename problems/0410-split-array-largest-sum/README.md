# 410. Split Array Largest Sum

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：二分答案。答案区间为 `[max(nums), sum(nums)]`，用贪心统计在给定上界下需要的最少段数，若不超过 k 则收缩上界。
- 复杂度：时间 O(n log sum)，空间 O(1)。累加用 64 位。

## 测试

- `[7,2,5,10,8], k=2` → 18；`[1,2,3,4,5], k=2` → 9；`[1,4,4], k=3` → 4。