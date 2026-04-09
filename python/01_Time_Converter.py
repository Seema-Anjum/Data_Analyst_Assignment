def convert_minutes(total_minutes):
    #get the number of hours
    hours = total_minutes // 60 

    #get the remaining minutes
    minutes = total_minutes % 60 

    #format the hour label based on singular or plural
    h_label = "hr" if hours == 1 else "hrs" 

    return f"{hours} {h_label} {minutes} minutes"

print(convert_minutes(135)) # Output: "2 hrs 15 minutes"
print(convert_minutes(60)) # Output: "1 hr 0 minutes"
print(convert_minutes(45)) # Output: "0 hrs 45 minutes"