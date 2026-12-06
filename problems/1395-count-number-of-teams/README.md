# 1395. Count Number of Teams

[LeetCode](https://leetcode.com/problems/count-number-of-teams/)

## 思路

三重循环枚举所有满足 `i < j < k` 的下标组合。
对每个三元组检查：

- `rating[i] < rating[j] < rating[k]`，或
- `rating[i] > rating[j] > rating[k]`。

满足任意一种就计入答案。

## 复杂度

- 时间：O(n³)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
