# 4137. Sort Array Using Prefix Reversals II

[LeetCode](https://leetcode.com/problems/sort-array-using-prefix-reversals-ii/)

## 思路

`nums` 是 `0..n-1` 的排列且 `n <= 8`，状态总数最多 `8! = 40320`，于是把「排列」当作图上的点：

- 状态编码：排列的字典序排名（Lehmer code），`rank = Σ cnt_i · (n-1-i)!`，升序排列的排名为 0；
- 边：对每个 `pre[j]`，翻转当前排列长度为 `pre[j]` 的前缀，边权 `cost[j]`；
- 求从起始排列到 0 号状态的最短路。边权均非负，用 Dijkstra + 二叉堆（堆用两个并行数组存 `(dist, rank)`，比较先 dist 后 rank，避免大距离值打包溢出）。

堆空仍不可达时返回 -1。

## 复杂度

- 时间：O(n! · m · log(n! · m))，`m = pre.length`
- 空间：O(n!)，`n <= 8` 时为 40320 个状态

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
