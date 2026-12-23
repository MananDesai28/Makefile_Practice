#include<stdio.h>
#include "temperature_conversion.h"

int main(){
	float temp;
	int ask;
	printf("1.Celsius to Fahrenheit\n2.Fahrenheit to Celsius\nWhich Conversion  to Opt:");
	scanf("%d",&ask);
	printf("Enter Temperature:");
	scanf("%f",&temp);
	if(ask==1){
		printf("Fahrenheit:%.4f F\n",Celsius_to_Fahrenheit(temp));
	}
	else{
		printf("Celsius:%.4f C\n",Fahrenheit_to_Celsius(temp));
	}
}
