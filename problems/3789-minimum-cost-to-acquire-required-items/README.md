# 3789. Minimum Cost to Acquire Required Items

[LeetCode](https://leetcode.com/problems/minimum-cost-to-acquire-required-items/)

## 思路

枚举双用道具数量 `t3`（0..max(need1, need2)），剩余需求分别乘 `cost1`/`cost2` 补齐，全程 64 位取最小。

## 复杂度

- 时间：O(max(need1, need2))
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
