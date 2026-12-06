# 1921. Eliminate Maximum Number of Monsters

[LeetCode](https://leetcode.com/problems/eliminate-maximum-number-of-monsters/)

## 思路

第 `i` 只怪到达城市需要 `ceil(dist[i] / speed[i])` 分钟。把到达时间升序排序后，第 `i` 只被消灭的怪必须在第 `i` 分钟完成，因此只需满足 `arrival[i] > i`。一旦出现 `arrival[i] <= i`，后面的怪只会更早到达，答案就是 `i`。

到达时间用 `(dist + speed - 1) / speed` 计算，排序采用原地堆排序。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
