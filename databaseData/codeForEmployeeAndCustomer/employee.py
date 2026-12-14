import random
import csv

first_Names = ["Alex", "Steve", "Alec", "Connor", "Conner", "Jack", "Rod", "Maddox", "Matt", "Matthew", "Lily", "Lila", "Jack", "Jackie", "Steven", "Chris", "Myah", "Renee", "Luke", "Max", "Dean", "Sean", "Shawn", "Oliva", "Kylie", "Hailey", "Maddison", "Maddy", "Alexa", "Jill", "Penny"]
last_Names = ["Blake", "Cooper", "Smith", "Johnson", "Willams", "Brown", "White", "Lopez", "Moore", "Davis", "Martinez", "Thomas", "Jones", "liu", "Zheng", "Cheng", "Kumar", "Gao", "Jones", "Jackson", "Collins", "Mahommes", "Robinson", "Harris"]
Area_code = ["201", "202", "206", "212", "213", "214", "303", "305", "312", "313", "404", "414", "415", "503", "920"]

roles = ["Vet", "General Staff"]

with open("employee_data.csv", mode="w", newline="") as file:
    writer = csv.writer(file)
    writer.writerow(["First Name", "Last Name", "Role", "Phone Number", "Age", "Email"])

    for i in range(200):
        phoneNumber = random.choice(Area_code) + "-" + str(random.randint(100, 999)) + "-" + str(random.randint(1000, 9999))
        first_name = random.choice(first_Names)
        last_name = random.choice(last_Names)
        age = random.randint(18, 70)
        email = (first_name + last_name).lower() + str(random.randint(1, 9)) + "@gmail.com"
        
        role = random.choice(roles)
        if role == "Vet":
            first_name = "Dr. " + first_name

        print(first_name, last_name)
        print("Role:", role)
        print("Phone Number:", phoneNumber)
        print("Age:", age)
        print("Email:", email)
        print("-----------")

        writer.writerow([first_name, last_name, role, phoneNumber, age, email])
