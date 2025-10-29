dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]


def substrings(string, dictionary)
  results = Hash.new
  split_string = string.split

  split_string.map do |item| 
    item.to_s.gsub!(/\W+/, '')
    item.downcase!
  end


  dictionary.each do |value|
    split_string.each do |word|
      if (word.include?(value))
        results[value] = results[value] == nil ? 1 : results[value] + 1
      end
    end
  end

  p results


  
end

substrings("Howdy partner, sit down! How's it going?", dictionary)