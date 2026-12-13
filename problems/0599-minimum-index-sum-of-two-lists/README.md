# 599. Minimum Index Sum of Two Lists

[LeetCode](https://leetcode.com/problems/minimum-index-sum-of-two-lists/)

## 思路

第一遍枚举所有同名项，用 `strcmp` 比较求最小的下标和；第二遍把所有下标和等于最小值的名字下标按下标 1 的顺序收集到结果数组。结果规模受较短列表长度限制。

## 复杂度

- 时间：O(n1*n2*L)
- 空间：O(n1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
