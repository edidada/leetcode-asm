# 2418. Sort the People

[LeetCode](https://leetcode.com/problems/sort-the-people/)

## 思路

生成下标数组，按对应身高降序做插入排序，再按下标顺序把名字指针写入结果。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
