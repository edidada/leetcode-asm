# 347. Top K Frequent Elements

[LeetCode](https://leetcode.com/problems/top-k-frequent-elements/)

## 思路

哈希表统计频次，再按 k 轮扫描取当前频次最高的元素。

## 复杂度

- 时间：O(n*k)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
