# 458. Poor Pigs

[LeetCode](https://leetcode.com/problems/poor-pigs/)

## 思路

每只猪在一个测试周期内可区分 `t = minutesToTest / minutesToDie + 1` 种状态（未死、某轮死、始终没死），p 只猪最多区分 `t^p` 个桶，答案是满足 `t^p >= buckets` 的最小 p，累乘时达到 buckets 即停止。

## 复杂度

- 时间：O(log_t buckets)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
