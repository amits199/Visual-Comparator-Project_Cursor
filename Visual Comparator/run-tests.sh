#!/bin/bash

echo "Visual Regression Testing"
echo "========================"

# Check if Maven is installed
if ! command -v mvn &> /dev/null; then
    echo "Error: Maven is not installed or not in PATH"
    echo "Please install Maven and try again"
    exit 1
fi

# Check if Java is installed
if ! command -v java &> /dev/null; then
    echo "Error: Java is not installed or not in PATH"
    echo "Please install Java 11 or higher and try again"
    exit 1
fi

echo ""
echo "Choose an option:"
echo "1. Create baseline images (first time setup)"
echo "2. Run visual regression tests"
echo "3. Run JUnit tests"
echo "4. Clean and build project"
echo "5. Exit"

read -p "Enter your choice (1-5): " choice

case $choice in
    1)
        echo ""
        echo "Creating baseline images..."
        mvn exec:java -Dexec.mainClass="com.visualregression.BaselineCreator"
        ;;
    2)
        echo ""
        echo "Running visual regression tests..."
        mvn exec:java -Dexec.mainClass="com.visualregression.Main"
        ;;
    3)
        echo ""
        echo "Running JUnit tests..."
        mvn test
        ;;
    4)
        echo ""
        echo "Cleaning and building project..."
        mvn clean install
        ;;
    5)
        echo ""
        echo "Exiting..."
        exit 0
        ;;
    *)
        echo ""
        echo "Invalid choice. Please try again."
        exit 1
        ;;
esac

echo ""
echo "Operation completed." 