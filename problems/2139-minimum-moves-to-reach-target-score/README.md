# 2139. Minimum Moves to Reach Target Score

[LeetCode](https://leetcode.com/problems/minimum-moves-to-reach-target-score/)

## 思路

正向考虑不容易确定何时翻倍，改为从 `target` 倒推：

- 还有翻倍次数时，如果当前值是偶数，直接除以 2 一定最优；
- 如果是奇数，先减 1 变成偶数再除以 2；
- 翻倍次数用完后，只能一步一步减到 1，剩余代价为 `target - 1`。

## 复杂度

- 时间：O(log target)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
