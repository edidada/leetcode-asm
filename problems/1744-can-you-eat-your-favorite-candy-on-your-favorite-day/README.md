# 1744. Can You Eat Your Favorite Candy on Your Favorite Day?

[LeetCode](https://leetcode.com/problems/can-you-eat-your-favorite-candy-on-your-favorite-day/)

## 思路

设 `prefix[i]` 为前 `i` 类糖果的总数。若要在第 `day` 天吃到第 `type` 类糖果：

- 到第 `day` 天结束时，最多吃 `(day + 1) * dailyCap` 颗，因此必须
  `prefix[type] < (day + 1) * dailyCap`，否则还没吃到该类型就已经吃完了；
- 到第 `day` 天开始时，至少已经吃了 `day + 1` 颗（每天至少一颗），因此必须
  `prefix[type + 1] >= day + 1`，否则该类型在第 `day` 天前就已经吃完。

对每个查询用前缀和做区间判断即可。

## 复杂度

- 时间：O(n + q)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
