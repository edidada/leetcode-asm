# 1337. The K Weakest Rows in a Matrix

[LeetCode](https://leetcode.com/problems/the-k-weakest-rows-in-a-matrix/)

## 思路

逐行统计 1 的数量，存入静态数组。随后进行 `k` 轮稳定选择：
每轮扫描所有尚未使用的行，选择 1 数量最少的一行；
若数量相同，则下标更小者优先，这正好满足题目要求的稳定顺序。
每轮把选中的行下标写入结果并标记为已使用。

## 复杂度

- 时间：O(m · n + k · m)
- 空间：O(m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
