# 3362. Zero Array Transformation III（GAS 版）

[LeetCode](https://leetcode.com/problems/zero-array-transformation-iii/)

## 思路

从左到右处理下标 i，覆盖它的已用查询数必须达到 nums[i]。把所有左端点为 i 的查询按右端点放进大根堆；覆盖数不够时反复取右端点最远的查询（它最有用），并用差分数组维护覆盖数。堆空或最大右端点小于 i 即无解。答案 = 查询总数 - 实际用掉的查询数。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O((n+q) log q)
- 空间：O(n+q)

> LeetCode does not accept assembly submissions; verified by the C test driver locally and in CI.
