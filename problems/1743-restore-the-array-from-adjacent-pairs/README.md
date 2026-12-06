# 1743. Restore the Array From Adjacent Pairs

[LeetCode](https://leetcode.com/problems/restore-the-array-from-adjacent-pairs/)

## 思路

把每个值看作图上的节点，相邻对就是一条边。由于原数组是一条链，除两个端点外每个值恰好有两个邻居。

1. 用两个数组记录每个值的前两个邻居，并统计出现次数；
2. 找到只出现一次的值作为起点；
3. 从起点出发，每次选择不是上一个节点的那个邻居，依次得到整个数组。

值域为 `[-100000, 100000]`，统一加 `100000` 后可以直接用数组做映射。

## 复杂度

- 时间：O(n + V)
- 空间：O(n + V)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
