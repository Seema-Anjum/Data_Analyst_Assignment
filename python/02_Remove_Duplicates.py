def remove_duplicates(input_string):
    unique_string = ""

    #loop through each character in the input string
    for char in input_string:
        if char not in unique_string:
            unique_string += char 
    return unique_string

text="Data Analyst Assignment"        
result = remove_duplicates(text) 

print(f"Original String: {text}")
print(f"Unique Characters: {result}")