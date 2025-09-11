# read -p "Hello World:     " hello
# if [ $hello -eq 69 ]; then
#     echo "69"
# fi
# for i in {0..5}
# do
#     echo "$i"
# done
# echo ___________________________
# for ((i=0;i<5;i++))
# do
#     if[ $i -eq 5]; then
#         break
#     echo "$i"
# done
arr=(10 20 30 40 50)
unset arr[2]
echo ${#arr[*]}
echo ${arr[*]}
