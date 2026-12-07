# 337. House Robber III

[LeetCode](https://leetcode.com/problems/house-robber-iii/)

## 思路

树形 DP，每棵子树返回两个量：`g(n)` 表示 n 未被抢时子树的最优值（两个孩子都可以自由选择），`f(n)` 表示子树的最优值。转移为

- `g(n) = f(l) + f(r)`
- `f(n) = max(n.val + g(l) + g(r), g(n))`

根结点答案取 `f(root)`。注意「抢 n」时只能用孩子的 `g`，若误用孩子的 `f` 就会出现父子同时被抢，答案偏大。

## 复杂度

- 时间：O(n)
- 空间：O(h)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
