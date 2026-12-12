# 77. Combinations

[LeetCode](https://leetcode.com/problems/combinations/)

## 思路

回溯 DFS(start, depth)：值从 start 递增枚举到 n，取满 k 个就把路径拷进静态缓冲。不需要额外去重，枚举顺序天然保证字典序。

## 复杂度

- 时间 O(C(n,k)·k)，空间 O(k)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（固定用例 + 与参考实现对拍）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
