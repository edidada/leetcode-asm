# 1774. Closest Dessert Cost

[LeetCode](https://leetcode.com/problems/closest-dessert-cost/)

## 思路

每种配料最多取 2 份，种类数最多 10，直接 DFS 枚举每个配料的 0 / 1 / 2 份。
对每个基料得到若干成本，维护与 `target` 距离最小的成本；距离相同时选择较小的成本。

## 复杂度

- 时间：O(baseCostsSize * 3^toppingCostsSize)
- 空间：O(toppingCostsSize)（递归栈）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
