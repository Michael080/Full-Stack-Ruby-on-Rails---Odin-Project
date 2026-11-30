# ::IO (class IO) - all i/o methods are derived from this class and
# implemented in the Kernel module

# putc - used to write single char to standard output
str = "Hello Ruby!"
putc str # no newline => H


# opening & closing files
#
# File.new method
=begin
my_file = File.new('code.rb', 'w') # `w`: write file
  puts 'imma file maybe'
my_file.close # file must be closed

# File.open method
File.open('code.rb', "r") do |aFile|
  # process the file
  puts "aFile: #{aFile}"
end


# reading & writing files
#
# sysread method - used to read contents of file
aFile = File.new("code.rb", "r")
  if aFile
    content = aFile.sysread(20)
    puts "content: #{content}"
  else
    puts "Unable to open file!"
  end
aFile.close

# each_byte method
aFile = File.new("code.rb", "r+")
  if aFile
    aFile.syswrite("ABCDEF")
    aFile.each_byte { |ch| putc ch; putc ?. }
  else
    puts "Unable to open file!"
  end
aFile.close
=end

# IO.readlines - one of the IO class methods which returns the contents
# of the file line by line
code_file_array = IO.readlines("code.rb")
puts
puts code_file_array[0] # => line 1
puts code_file_array[1] # => line 2

# IO.foreach method - reads file line by line
IO.foreach("code.rb") do |block|
  puts "via foreach: #{block}"
end


# renaming & deleting files
# ONLY works when file `test1.txt` exists
# File.rename("test1.txt", "test2.txt")


# file modes & ownership
# may need to give ruby sudo perms to perform action
=begin
file = File.new("test.txt", "w") # create =>
file.chmod(0755)
=end


# file inquiries - various methods for checking files
# check if file exists 
File.open("test.txt") if File::exist?("test.txt")

# check if file is... a file
File.file?("test.txt") # true/false => true

# check if a dir
File::directory?("/usr/local/bin") # true/false => true

# **NOTE:** there are many other "file inquiry" methods


# directory navigation
# change
Dir.chdir("../assignment") # => cd ../assignment (current project dir)
# print pwd
puts Dir.pwd # => pwd => ../assignment (*see above command*)
puts Dir.entries("./").join(' ')

# loop over dir entries
Dir.foreach("../assignment/") do |entry|
   puts entry
end

# **NOTE:** there are many other directory related methods
