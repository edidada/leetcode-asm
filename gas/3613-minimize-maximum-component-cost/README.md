# 3613. Minimize Maximum Component Cost（GAS 版）

[LeetCode](https://leetcode.com/problems/minimize-maximum-component-cost/)

## 思路

把边按权重从小到大排序，依次加入并查集。加入一条边后如果连通分量数降到 `k` 或更少，说明：

- 当前这条边是必须保留的最大权重边；
- 所有还没加入的边权重都更大，可以全部删除。

因此当前边的权重就是最小的“分量最大边权”上界。若 `k >= n`，直接返回 0。排序使用原地堆排序，避免依赖额外库。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(E log E + (n + E) α(n))
- 空间：O(n + E)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
