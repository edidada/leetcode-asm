# 1711. Count Good Meals

[LeetCode](https://leetcode.com/problems/count-good-meals/)

## 思路

一餐是 "good meal" 当且仅当两个数的和是 2 的幂。按顺序扫描数组，先用
计数数组记录已经出现过的值；对当前值 `v`，枚举所有不超过 `2^21` 的
2 的幂 `p`，累加 `count[p - v]` 即可得到以 `v` 为后一个元素的好餐数量。
最后把 `v` 加入计数数组。

## 复杂度

- 时间：O(n * 22)
- 空间：O(max(deliciousness))

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
