# 1722. Minimize Hamming Distance After Swap Operations

[LeetCode](https://leetcode.com/problems/minimize-hamming-distance-after-swap-operations/)

## 思路

把可以互相交换的下标看作图的连通分量，用并查集维护。同一连通分量内的 `source` 元素可以任意重新排列，因此可以让它们尽量匹配同分量内的 `target` 值。

对每个分量：

1. 统计 `source` 中每个值出现的次数；
2. 遍历 `target`，能匹配到相同的 `source` 值就配对并消耗一个；
3. 分量大小减去匹配数，就是该分量无法避免的不匹配数。

用时间戳数组避免每次清空计数数组。

## 复杂度

- 时间：O((n + m)·α(n))
- 空间：O(n + V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
