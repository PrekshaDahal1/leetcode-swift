// Two Sum (LeetCode 1) - leetcode.com/problems/two-sum
// Approach: store each number with its index in a dictionary. For each number, look up target minus number. If it's there, return both indices.
// Time: O(n), Space: O(n)

class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var seen: [Int: Int] = [:]
        for (i, num) in nums.enumerated() {
            let need = target - num
            if let previousIndex = seen[need] {
                return [previousIndex, i]
            }
            seen[num] = i
        }
        return []
    }
}   
