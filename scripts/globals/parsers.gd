extends Node


func parse_money(money: int) -> String:
	var stringMoney = str(money)
	if money >= 1000000:
		stringMoney = adjust_money_string(stringMoney, "M", 5)
	elif money >= 1000: 
		stringMoney = adjust_money_string(stringMoney, "k", 2)
	
	return "$" + stringMoney

## This is kinda ineficient but gets the job done
func adjust_money_string(baseString: String, valueType: String, shift: int) -> String:
	baseString = baseString.erase(baseString.length() - shift, shift)
	baseString = baseString.insert(baseString.length() - 1, ",")
	if baseString[baseString.length() - 1] == '0':
		baseString = baseString.erase(baseString.length() - 2, 2)
	return baseString + valueType
