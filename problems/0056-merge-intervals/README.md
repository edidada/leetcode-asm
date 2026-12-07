# 56. Merge Intervals

[LeetCode](https://leetcode.com/problems/merge-intervals/)

## 思路

先按左端点插入排序，再顺序扫描合并重叠区间，结果以扁平数组返回。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
