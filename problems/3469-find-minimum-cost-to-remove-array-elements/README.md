# 3469. Find Minimum Cost to Remove Array Elements

[LeetCode](https://leetcode.com/problems/find-minimum-cost-to-remove-array-elements/)

## 思路

每次只能从前三个元素中删掉两个，删完后会剩下一个，它继续参与下一轮。因此状态可以表示为 `(pos, carry)`：`nums[carry]` 是之前剩下的那个元素，`nums[pos..]` 还没处理。

从 `{carry, nums[pos], nums[pos+1]}` 中选两个删除，代价是二者最大值；枚举保留哪一个进行转移。元素不足三个时一次性删除，代价为剩余元素最大值。

## 复杂度

- 时间：O(n^2)
- 空间：O(n^2)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
