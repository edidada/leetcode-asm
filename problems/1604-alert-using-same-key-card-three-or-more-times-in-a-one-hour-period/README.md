# 1604. Alert Using Same Key-Card Three or More Times in a One Hour Period

[LeetCode](https://leetcode.com/problems/alert-using-same-key-card-three-or-more-times-in-a-one-hour-period/)

## 思路

1. 把时间字符串转成分钟数；
2. 对"人 + 时间"整体排序（同一个人内部按时间递增）；
3. 扫描每个连续同名分组，检查是否存在连续三次刷卡跨度不超过 60 分钟；
4. 符合条件的人名收集起来，再按字典序排序输出。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
