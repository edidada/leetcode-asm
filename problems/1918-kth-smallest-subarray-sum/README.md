# 1918. Kth Smallest Subarray Sum

[LeetCode](https://leetcode.com/problems/kth-smallest-subarray-sum/)

## 思路

答案一定落在 `[最小元素, 数组总和]` 内，因此二分这个和。对每个候选值 `mid`，用滑动窗口统计和不超过 `mid` 的连续子数组个数：

- 右端点右移时把元素加入窗口；
- 当窗口和超过 `mid` 时移动左端点；
- 以当前右端点结尾的合法子数组有 `right - left + 1` 个。

若个数大于等于 `k`，则第 `k` 小的和不超过 `mid`，否则下界右移。由于元素均为正数，窗口具有单调性。

## 复杂度

- 时间：O(n log S)，S 为元素总和
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
