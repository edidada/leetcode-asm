# 1615. Maximal Network Rank

[LeetCode](https://leetcode.com/problems/maximal-network-rank/)

## 思路

两个城市之间的网络秩为：

```
rank(a, b) = degree[a] + degree[b] - (a 与 b 之间是否有直连道路 ? 1 : 0)
```

先统计每个城市的度数，并用邻接矩阵记录直连关系；然后枚举所有点对，取最大的秩。由于 `n <= 100`，矩阵和两重枚举都可以接受。

## 复杂度

- 时间：O(n^2 + m)
- 空间：O(n^2)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
