# 1345. Jump Game IV

[LeetCode](https://leetcode.com/problems/jump-game-iv/)

## 思路

从下标 0 出发做 BFS，邻居有三类：`i-1`、`i+1`、以及所有 `arr[j] == arr[i]` 的 `j`。

朴素实现会反复遍历同值下标导致 O(n²)。做法是先把下标按值排序，得到每个「同值区间」的左右端点；BFS 中每个区间只展开一次（用 `exp` 标记），因为第二次展开时区间里所有点必然已经访问过。这样每个下标只入队一次，总复杂度线性。

## 复杂度

- 时间：O(n log n)（排序部分，基数排序为 O(n)）
- 空间：O(n)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
