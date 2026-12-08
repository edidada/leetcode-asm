# 3207. Maximum Points After Enemy Battles

[LeetCode](https://leetcode.com/problems/maximum-points-after-enemy-battles/)

## 思路

每次都击败能量最低的敌人最划算；其余敌人可以在拥有至少 1 分后从强到弱转化为能量。设最小敌人能量为 `mn`、总能量为 `sum`，则：

- 若 `currentEnergy < mn`，答案为 0；
- 否则答案为 `(currentEnergy + sum - mn) / mn`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
