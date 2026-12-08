# 3613. Minimize Maximum Component Cost

[LeetCode](https://leetcode.com/problems/minimize-maximum-component-cost/)

## 思路

把边按权重从小到大排序，依次加入并查集。加入一条边后如果连通分量数降到 `k` 或更少，说明：

- 当前这条边是必须保留的最大权重边；
- 所有还没加入的边权重都更大，可以全部删除。

因此当前边的权重就是最小的“分量最大边权”上界。若 `k >= n`，直接返回 0。排序使用原地堆排序，避免依赖额外库。

## 复杂度

- 时间：O(E log E + (n + E) α(n))
- 空间：O(n + E)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
