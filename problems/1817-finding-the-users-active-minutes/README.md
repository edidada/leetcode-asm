# 1817. Finding the Users Active Minutes

[LeetCode](https://leetcode.com/problems/finding-the-users-active-minutes/)

## 思路

将每条日志的 `(用户 id, 分钟)` 打包成一个 64 位整数（高 32 位为 id，低 32 位为分钟），排序后同一用户的记录相邻，且同一用户内分钟也升序。顺序扫描即可得到每个用户的唯一活跃分钟数，再用桶 `answer[分钟数-1]++` 统计每种活跃分钟数对应的用户数量。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
