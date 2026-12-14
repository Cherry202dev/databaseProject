import random
import csv

first_Names = ["Alex", "Steve", "Alec", "Connor", "Conner", "Jack", "Rod", "Maddox", "Matt", "Matthew", "Lily", "Lila", "Jack", "Jackie", "Steven", "Chris", "Myah", "Renee", "Luke", "Max", "Dean", "Sean", "Shawn", "Oliva", "Kylie", "Hailey", "Maddison", "Maddy", "Alexa", "Jill", "Penny","Justin","Sam","Kevin","Henry","Andy","Taylor","Chloe", "Mia", "Sophia", "Emma", "Ava", "Grace", "Hannah", "Natalie", "Zoe", "Claire", "Liam", "Noah", "Ethan", "Mason", "Logan", "Lucas", "Jacob", "Caleb", "Owen", "Nathan"]
last_Names = ["Blake", "Cooper", "Smith", "Johnson", "Willams", "Brown", "White", "Lopez", "Moore", "Davis", "Martinez", "Thomas", "Jones", "liu", "Zheng", "Cheng", "Kumar", "Gao", "Jones", "Jackson", "Collins", "Mahommes", "Robinson", "Harris", "Keys","Hart","Rodriguez","Henry","Moore","Hook","Puth","Reid","Swift","Miller", "Wilson", "Anderson", "Taylor", "Hernandez", "Garcia", "Martin", "Lee", "Perez", "Thompson", "Sanchez", "Clark", "Ramirez", "Lewis", "Walker", "Young", "Allen", "King", "Wright", "Scott"]
Area_code = ["201", "202", "206", "212", "213", "214", "303", "305", "312", "313", "404", "414", "415", "503", "920"]

upper_level = ["Manager", "assistant Manager", "janator", "Dr.", "Cashier"]

with open("people_data.csv", mode="w", newline="") as file:
    writer = csv.writer(file)
    writer.writerow(["First Name", "Last Name", "Phone Number", "Age", "Email"])

    for i in range(1000):
        phoneNumber = random.choice(Area_code) + "-" + str(random.randint(100, 999)) + "-" + str(random.randint(1000, 9999))
        first_name = random.choice(first_Names)
        last_name = random.choice(last_Names)
        age = random.randint(16, 100)
        email = (first_name + last_name).lower() + str(random.randint(1, 9)) + "@gmail.com"
        
        role = random.choice(upper_level + ["Customer"] * 10)
        if role == "Dr.":
            first_name = "Dr. " + first_name

        print(first_name, last_name)
        print("Phone Number:", phoneNumber)
        print("Age:", age)
        print("Email:", email)
        print("-----------")

        writer.writerow([first_name, last_name, phoneNumber, age, email])
