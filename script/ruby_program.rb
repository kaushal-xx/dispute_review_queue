# script/ruby_program.rb

def longest_ones(nums, k)
    left = 0
    zeros = 0
    max_len = 0
  
    nums.each_with_index do |num, right|
      zeros += 1 if num == 0
  
      # Shrink window until we have at most k zeros
      while zeros > k
        zeros -= 1 if nums[left] == 0
        left += 1
      end
  
      max_len = [max_len, right - left + 1].max
    end
  
    max_len
  end
  
  # Example usage:
  nums = [1,1,1,0,0,0,1,1,1,1,0]
  k = 2  # you can change this
  
  
  result = longest_ones(nums, k)
  puts "Maximum number of consecutive 1's (with at most #{k} zero flips): #{result}"