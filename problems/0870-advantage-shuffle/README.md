# 870. Advantage Shuffle

[LeetCode](https://leetcode.com/problems/advantage-shuffle/)

## 思路

把 nums1 升序排序、把 nums2 的下标按值排序。对 nums2 最大的未处理元素：如果 nums1 当前最大值能赢过它就用最大值，否则用 nums1 的最小值（反正赢不了，牺牲最小值）。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
