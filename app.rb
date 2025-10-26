def stock_picker(arr) 
  max = 0
  buyInd = 0
  sellInd = 0

  n = arr.length
  for i in 0...n
    if arr[i] == arr.max && i == 0
      next
    end
    if arr[-1] == arr.min
      n -= 1
    end
    
    for j in i + 1...n
      if arr[j] - arr[i] > max
        max = arr[j] - arr[i]
        buyInd = i
        sellInd = j
      end
    end
  end
 
  [buyInd, sellInd] 
end
