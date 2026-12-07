# 2550. Count Collisions of Monkeys on a Polygon

[LeetCode](https://leetcode.com/problems/count-collisions-of-monkeys-on-a-polygon/)

## 思路

每只猴子独立选择顺时针或逆时针，共 `2^n` 种走法。只有“全部顺时针”和“全部逆时针”这 2 种情况不会发生碰撞，因此答案为 `2^n - 2`。用快速幂对 `1e9+7` 取模。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
