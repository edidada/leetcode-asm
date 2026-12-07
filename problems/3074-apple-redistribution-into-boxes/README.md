# 3074. Apple Redistribution into Boxes

[LeetCode](https://leetcode.com/problems/apple-redistribution-into-boxes/)

## 思路

先统计所有苹果的总数。把箱子容量升序排序，然后从最大的箱子开始累加容量，直到总容量不小于苹果总数，此时使用的箱子数量最少。

## 复杂度

- 时间：O(m log m)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
