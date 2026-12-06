# 1971. Find if Path Exists in Graph

[LeetCode](https://leetcode.com/problems/find-if-path-exists-in-graph/)

## 思路

并查集。初始时每个点各自成集合，遍历所有边把两个端点合并；最后检查 `source` 与 `destination` 的根是否相同。查找时使用路径减半压缩，避免树过高。

## 复杂度

- 时间：O(n + m · α(n))，接近线性
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
