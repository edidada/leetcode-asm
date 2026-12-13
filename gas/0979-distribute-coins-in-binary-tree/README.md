# 979. Distribute Coins in Binary Tree

[LeetCode](https://leetcode.com/problems/distribute-coins-in-binary-tree/)

## 思路

后序遍历，函数返回该子树的盈余 `sum(coins) - size`。子树整体需要向外送出的硬币数就是 `|盈余|`，这些硬币必须经过「子树到父节点」这条边，因此把左右子树的绝对值累加到答案即可。

## 复杂度

- 时间 O(n)，空间 O(h)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
