# 2545. Sort the Students by Their Kth Score

[LeetCode](https://leetcode.com/problems/sort-the-students-by-their-kth-score/)

## 思路

把每行的指针收集起来，按第 k 列分数做降序插入排序，返回重排后的行指针数组与列大小。

## 复杂度

- 时间：O(m^2)
- 空间：O(m)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
