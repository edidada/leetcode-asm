# 2350. Shortest Impossible Sequence of Rolls

[LeetCode](https://leetcode.com/problems/shortest-impossible-sequence-of-rolls/)

## 思路

长度为 `L` 的任意序列都能作为子序列出现，等价于能在 `rolls` 中从左到右找出 `L` 组互不重叠的、都包含 `1..k` 全部点数的区间。

因此一次扫描：用布尔数组记录当前组已经收集到的点数，凑齐 `k` 个就表示完成了一组，答案加一并清空记录。最终答案是完成组数加一——第一个无法凑齐的长度。

清空数组的总代价不会超过 O(n)：每完成一组至少消耗 `k` 个 roll。

## 复杂度

- 时间：O(n + k)
- 空间：O(k)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
