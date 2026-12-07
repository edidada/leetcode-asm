# 2870. Minimum Number of Operations to Make Array Empty

[LeetCode](https://leetcode.com/problems/minimum-number-of-operations-to-make-array-empty/)

## 思路

相同数字必须一起删除，不同数字互不影响。统计每个值的出现次数 `c`：

- `c == 1` 时无法删除，返回 -1；
- 否则每次删除 2 个或 3 个，最少次数为 `ceil(c / 3)`。

由于值域很大，先排序，再扫描连续相同元素得到每个值的出现次数并累加。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
