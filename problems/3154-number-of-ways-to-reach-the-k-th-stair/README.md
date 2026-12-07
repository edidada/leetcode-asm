# 3154. Find Number of Ways to Reach the K-th Stair

[LeetCode](https://leetcode.com/problems/find-number-of-ways-to-reach-the-k-th-stair/)

## 思路

从 1 号台阶出发，向下只能走一格且不能连续向下；第 j 次向上跳的步长是 `2^j`。
用 DFS 搜索状态 `(jump 编号, 已向下次数, 上一步是否向下)`，每到达 k 就计数一次，
并允许继续操作后再次到达 k。当前位置只由 `2^jump - down` 决定，因此用记忆化
避免重复搜索。若当前位置超过 k+1，由于不能连续向下，之后无法再回到 k，可以剪枝。

## 复杂度

- 时间：O(log² k)
- 空间：O(log² k)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
