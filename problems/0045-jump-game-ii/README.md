# 45. Jump Game II

[LeetCode](https://leetcode.com/problems/jump-game-ii/)

## 思路

贪心按层推进：`farthest` 记录从当前这一层能跳到的最远下标，`curEnd` 是本层最右端。扫描时不断用 `i + nums[i]` 刷新 `farthest`，一旦 `i` 走到 `curEnd` 就说明这一层走完了——步数加一，并把 `curEnd` 前移到 `farthest`。

只需要扫到倒数第二个元素，最后一个位置不用再起跳。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动（含 500 组随机与 O(n²) 最短路对拍）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
