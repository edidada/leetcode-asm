# 416. Partition Equal Subset Sum

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：总和为奇数直接返回 false；否则把问题转成「能否用若干元素凑出 sum/2」，一维布尔数组倒序更新。
- 复杂度：时间 O(n·sum)，空间 O(sum)。

## 测试

- `[1,5,11,5]` 可划分；`[1,2,3,5]` 不可；`[1,1]` 可；`[2,2,3,5]` 不可。