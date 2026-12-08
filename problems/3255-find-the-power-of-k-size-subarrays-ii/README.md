# 3255. Find the Power of K-Size Subarrays II

[LeetCode](https://leetcode.com/problems/find-the-power-of-k-size-subarrays-ii/)

## 思路

预处理 `run[i]`：以位置 `i` 结尾的“连续 +1”段长度。

- 若 `i > 0` 且 `nums[i] == nums[i-1] + 1`，则
  `run[i] = run[i-1] + 1`；
- 否则 `run[i] = 1`。

对于窗口起点 `s`，只需检查 `run[s+k-1] >= k`：

- 成立时窗口严格连续递增，power 为 `nums[s+k-1]`；
- 否则为 `-1`。

每个窗口 O(1)，总复杂度 O(n)。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
