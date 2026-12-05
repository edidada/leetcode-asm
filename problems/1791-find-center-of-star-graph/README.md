# 1791. Find Center of Star Graph

[LeetCode](https://leetcode.com/problems/find-center-of-star-graph/)

## 思路

星形图中每条边都包含中心节点，所以任意两条边一定共享中心节点。只需检查前两条边：
若第一条边的某个端点与第二条边的任一端点相同，该端点就是中心。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
