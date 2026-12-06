# 1630. Arithmetic Subarrays

[LeetCode](https://leetcode.com/problems/arithmetic-subarrays/)

## 思路

对每个询问 `[l[i], r[i]]`，把区间元素复制到临时数组，做一次插入排序，
然后检查相邻元素的差值是否全部相等。所有询问的结果写入静态 `bool` 数组。

## 复杂度

- 时间：O(q * m^2)，其中 m 为区间长度
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
