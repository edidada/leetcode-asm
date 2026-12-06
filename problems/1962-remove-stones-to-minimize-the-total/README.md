# 1962. Remove Stones to Minimize the Total

[LeetCode](https://leetcode.com/problems/remove-stones-to-minimize-the-total/)

## 思路

每次应该选当前最大的石堆，因为移除量 `floor(x / 2)` 随 `x` 增大而增大。用大顶堆模拟 `k` 次操作：

1. 取堆顶 `x`；
2. 该堆变为 `x - floor(x/2) = ceil(x/2)`；
3. 调整堆，重复。

同时维护剩余总和，`k` 次后返回总和。堆排序/调整为 O(log n)。

## 复杂度

- 时间：O((n + k) log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
