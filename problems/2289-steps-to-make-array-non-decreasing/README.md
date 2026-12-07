# 2289. Steps to Make Array Non-decreasing

[LeetCode](https://leetcode.com/problems/steps-to-make-array-non-decreasing/)

## 思路

每一步会删除所有满足 `nums[i-1] > nums[i]` 的元素，也就是删除下降关系右侧的
元素。用单调栈维护尚未被删除的下标，栈中元素的值严格递减。处理当前元素时，
不断弹出值不大于它的栈顶，并记录这些元素被删除所需的步数最大值 `cur`：

- 若弹出后栈为空，当前元素是新的最大值，永远不会被删除，`dp[i]=0`；
- 否则当前元素会在 `cur+1` 步后被删除。

答案是所有 `dp[i]` 的最大值。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
