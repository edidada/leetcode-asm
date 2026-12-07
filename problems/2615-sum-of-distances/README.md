# 2615. Sum of Distances

[LeetCode](https://leetcode.com/problems/sum-of-distances/)

## 思路

把每个下标按 `(nums[i], i)` 编码成 64 位键后排序，相同值的下标在数组中连续。对每个同值组，用组内下标前缀和计算每个位置的贡献：

- 左侧：`idx * leftCount - leftSum`
- 右侧：`rightSum - idx * rightCount`

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
