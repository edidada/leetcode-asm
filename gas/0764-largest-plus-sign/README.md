# 764. Largest Plus Sign

[LeetCode](https://leetcode.com/problems/largest-plus-sign/)

## 思路

先建 0/1 网格（雷点为 0），再分别沿行和列扫描：正向累计连续 1 的长度，反向扫描时与已有值取较小值。这样每个格子得到「左右较短臂长」和「上下较短臂长」，两者取小就是该格可形成的加号阶数，全局取最大。

## 复杂度

- 时间 O(n²)，空间 O(n²)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
