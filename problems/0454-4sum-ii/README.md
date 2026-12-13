# 454. 4Sum II

[LeetCode](https://leetcode.com/problems/4sum-ii/)

## 思路

把四个数组分成两组：先用开放寻址哈希表统计 `nums1[i] + nums2[j]` 每种和的出现次数（表长 2^18，键为和，冲突时线性探测），再枚举 `nums3[k] + nums4[l]` 并累加 `-(该和)` 的计数，即为四元组个数。

## 复杂度

- 时间：O(n²)
- 空间：O(n²) 静态哈希表

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
