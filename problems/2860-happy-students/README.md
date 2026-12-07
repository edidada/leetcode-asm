# 2860. Happy Students

[LeetCode](https://leetcode.com/problems/happy-students/)

## 思路

设选中 `k` 个学生。被选中的学生需要 `k > nums[i]`，未选中的学生需要 `k < nums[i]`，因此 `nums[i] == k` 的学生不允许存在。将数组排序后，被选中的一定是前 `k` 个元素，只需检查：

- `k == 0` 或 `nums[k-1] < k`
- `k == n` 或 `nums[k] > k`

枚举 `k = 0..n` 统计合法方案数。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)（原地排序）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
