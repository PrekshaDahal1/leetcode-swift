// Product of Array Except Self (LeetCode 238) - leetcode.com/problems/product-of-array-except-self
// Approach: store the product of everything left of each index, then multiply by the product of everything to its right in a backward pass.
// Time: O(n), Space: O(1) extra, not counting the output array.

class Solution {
    func productExceptSelf(_ nums: [Int]) -> [Int] {
        var result = Array(repeating: 1, count: nums.count)

        // left to right: product of elements before i
        var prefix = 1
        for i in 0..<nums.count {
            result[i] = prefix
            prefix *= nums[i]
        }

        // right to left: multiply by product of elements after i
        var suffix = 1
        for i in stride(from: nums.count - 1, through: 0, by: -1) {
            result[i] *= suffix
            suffix *= nums[i]
        }

        return result
    }
}
