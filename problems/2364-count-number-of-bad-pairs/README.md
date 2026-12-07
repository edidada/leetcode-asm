# 2364. Count Number of Bad Pairs

[LeetCode](https://leetcode.com/problems/count-number-of-bad-pairs/)

## 思路

好数对满足 `nums[j] - nums[i] == j - i`，移项得 `nums[i] - i == nums[j] - j`。

于是问题转化为：统计差值 `nums[i] - i` 相同的有序下标对。用哈希表记录每个差值此前出现的次数，遍历时把该次数累加为“好数对”数量，最后用总对数 `n * (n - 1) / 2` 减去好数对数量即可。

哈希表采用开放寻址；值域较大，因此保存 64 位键，计数为 0 表示空槽。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
