# 2302. Count Subarrays With Score Less Than K

[LeetCode](https://leetcode.com/problems/count-subarrays-with-score-less-than-k/)

## 思路

子数组分数定义为 `sum * length`。数组中所有元素都是正数，所以当右端点固定、左端点右移时，区间和单调不增，分数也单调不增，满足滑动窗口的条件。

维护窗口 `[left, right]` 和窗口和 `sum`：

1. 把 `nums[right]` 加入窗口；
2. 当 `sum * (right - left + 1) >= k` 时，不断移出 `nums[left]`；
3. 此时以 `right` 结尾的合法子数组数量为 `right - left + 1`，累加。

乘积和答案都使用 64 位整数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
