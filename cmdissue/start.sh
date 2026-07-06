if id student1 &>/dev/null; then
    echo "User already exists"
else
    useradd -m student1
    echo "User created"
fi

echo 'export PATH=""' >> /home/student1/.bashrc

echo "PATH variable broken" 

