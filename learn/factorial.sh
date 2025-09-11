read var
result=1
for((i=1;i<=var;i++)) 
do
    result=$((result*i))
done
echo $result