# 851. Loud and Rich

[LeetCode](https://leetcode.com/problems/loud-and-rich/)

## 思路

`ans[i]` 先初始化为 `i`。对每条“a 比 b 有钱”的边反复松弛：若 `quiet[ans[a]] < quiet[ans[b]]`，则 `ans[b] = ans[a]`。松弛 n 轮即可覆盖传递闭包。

## 复杂度

- 时间：O(n·E)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
