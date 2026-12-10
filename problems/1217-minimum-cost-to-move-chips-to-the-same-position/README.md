# 1217. Minimum Cost to Move Chips to The Same Position

[LeetCode](https://leetcode.com/problems/minimum-cost-to-move-chips-to-the-same-position/)

## 思路

移动 2 格代价 0，移动 1 格代价 1。因此同奇偶的位置之间可以免费互相搬运，把所有筹码集中到某一个奇偶性上是零成本的；最后只需把另一奇偶性的筹码各花 1 挪过来。

答案就是 `min(奇数位置筹码数, 偶数位置筹码数)`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。