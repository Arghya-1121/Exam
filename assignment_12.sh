#!/bin/bash
DATAFILE="employees.txt"
while true; do
    echo "============================"
    echo " Employee Record Management "
    echo "============================"
    echo "1. Insert new record"
    echo "2. Display all records"
    echo "3. Display salary of an employee (by ID)"
    echo "4. Exit"
    echo -n "Enter your choice: "
    read choice
    case $choice in
    1)
        echo -n "Enter Employee ID: "
        read id
        echo -n "Enter Name: "
        read name
        echo -n "Enter Designation: "
        read desig
        echo -n "Enter Salary: "
        read salary
        echo "$id|$name|$desig|$salary" >>$DATAFILE
        echo "Record inserted successfully."
        ;;
    2)
        if [ -s $DATAFILE ]; then
            echo "Employee Records:"
            echo "ID | Name | Designation | Salary"
            cat $DATAFILE
        else
            echo "No records found."
        fi
        ;;
    3)
        echo -n "Enter Employee ID: "
        read search_id
        record=$(grep "^$search_id|" $DATAFILE)
        if [ -n "$record" ]; then
            salary=$(echo "$record" | cut -d'|' -f4)
            echo "Salary of Employee ID $search_id is: $salary"
        else
            echo "Employee ID not found."
        fi
        ;;
    4)
        echo "Exiting program."
        exit 0
        ;;
    *)
        echo "Invalid choice, try again."
        ;;
    esac
done
